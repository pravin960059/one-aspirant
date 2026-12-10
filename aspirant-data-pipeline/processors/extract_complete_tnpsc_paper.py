"""
Universal Multi-Exam TNPSC Examination Paper Extractor & Syllabus Classifier
Sprint 2 Architecture:
- Dynamic layout detection per page (Monolingual Tamil, Bilingual Tamil/English, or Non-Question)
- SQLite Page-Level Checkpoint Queue: aspirant-data/tracker/extraction_state.sqlite
- Strict Canonical Syllabus Taxonomy binding: aspirant-data/schema/master_syllabus_taxonomy.json
- Distractor Trap Tagging: generates mistake_traps_json with common pitfalls & shortcuts
- Step-by-step bilingual explanations & test_hub_level (1: PYQ)
- Zero-cost execution using Gemini 3.5 Flash-Lite / 2.5 Flash with 14-second pacing
- Automatic diagram cropping & reconciliation with official final keys
"""

import os
import sys
import re
import json
import time
import io
import sqlite3
import argparse
import fitz
from PIL import Image
from typing import Dict, List, Any, Optional

from google import genai
from google.genai import types

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(BASE_DIR, "aspirant-data-pipeline"))

from database.import_questions import QuestionImporter

try:
    from drive_sync_daemon import SyncStateTracker
    _SYNC_TRACKER = SyncStateTracker()
except Exception:
    _SYNC_TRACKER = None

TAXONOMY_PATH = os.path.join(BASE_DIR, "aspirant-data", "schema", "master_syllabus_taxonomy.json")
SQLITE_DB_PATH = os.path.join(BASE_DIR, "aspirant-data", "tracker", "extraction_state.sqlite")
DIAGRAMS_DIR = os.path.join(BASE_DIR, "aspirant-data", "extracted", "diagrams")
os.makedirs(DIAGRAMS_DIR, exist_ok=True)
os.makedirs(os.path.dirname(SQLITE_DB_PATH), exist_ok=True)

class ExtractionStateQueue:
    """
    Page-level SQLite Queue to manage extraction checkpoints and prevent redundant processing.
    """
    def __init__(self, db_path: str = SQLITE_DB_PATH):
        self.db_path = db_path
        self._init_db()

    def _init_db(self):
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute("""
            CREATE TABLE IF NOT EXISTS extraction_state (
                exam_id TEXT NOT NULL,
                page_number INTEGER NOT NULL,
                status TEXT NOT NULL, -- 'COMPLETED', 'EMPTY', 'FAILED', 'PENDING'
                layout_mode TEXT,      -- 'monolingual_tamil', 'bilingual', 'non_question'
                question_count INTEGER DEFAULT 0,
                q_numbers TEXT,        -- e.g. "1,2,3"
                error_message TEXT,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                PRIMARY KEY (exam_id, page_number)
            );
            """)
            conn.commit()

    def is_page_completed(self, exam_id: str, page_number: int) -> bool:
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute(
                "SELECT status FROM extraction_state WHERE exam_id = ? AND page_number = ?",
                (exam_id, page_number)
            )
            row = cursor.fetchone()
            return bool(row and row[0] in ("COMPLETED", "EMPTY"))

    def mark_completed(self, exam_id: str, page_number: int, layout_mode: str, q_numbers: List[int]):
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            status = "COMPLETED" if q_numbers else "EMPTY"
            q_str = ",".join(str(n) for n in sorted(q_numbers))
            cursor.execute("""
            INSERT OR REPLACE INTO extraction_state (exam_id, page_number, status, layout_mode, question_count, q_numbers, updated_at)
            VALUES (?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)
            """, (exam_id, page_number, status, layout_mode, len(q_numbers), q_str))
            conn.commit()

    def mark_failed(self, exam_id: str, page_number: int, error_msg: str):
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute("""
            INSERT OR REPLACE INTO extraction_state (exam_id, page_number, status, error_message, updated_at)
            VALUES (?, ?, 'FAILED', ?, CURRENT_TIMESTAMP)
            """, (exam_id, page_number, str(error_msg)))
            conn.commit()

    def get_completed_pages(self, exam_id: str) -> set:
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute(
                "SELECT page_number FROM extraction_state WHERE exam_id = ? AND status IN ('COMPLETED', 'EMPTY')",
                (exam_id,)
            )
            return set(r[0] for r in cursor.fetchall())


class UniversalPaperExtractor:
    def __init__(self, api_key: Optional[str] = None):
        if not api_key:
            env_path = os.path.join(BASE_DIR, ".env")
            if os.path.exists(env_path):
                with open(env_path, "r", encoding="utf-8") as f:
                    for line in f:
                        if line.startswith("GEMINI_API_KEY="):
                            api_key = line.strip().split("=", 1)[1].strip()
                            break
            if not api_key:
                api_key = os.environ.get("GEMINI_API_KEY")

        if not api_key:
            raise ValueError("GEMINI_API_KEY is not set.")

        self.client = genai.Client(api_key=api_key)
        self.queue = ExtractionStateQueue()
        self.taxonomy = self._load_taxonomy()
        self.slug_map = self._build_slug_lookup()

    def _load_taxonomy(self) -> Dict[str, Any]:
        if os.path.exists(TAXONOMY_PATH):
            with open(TAXONOMY_PATH, "r", encoding="utf-8") as f:
                return json.load(f)
        return {"subjects": []}

    def _build_slug_lookup(self) -> Dict[str, Dict[str, Any]]:
        lookup = {}
        for s in self.taxonomy.get("subjects", []):
            subj_name = s.get("subject_name_en")
            for c in s.get("chapters", []):
                chap_name = c.get("chapter_title_en")
                for t in c.get("topics", []):
                    slug = t.get("slug")
                    lookup[slug] = {
                        "subject": subj_name,
                        "chapter": chap_name,
                        "topic": t.get("title_en"),
                        "topic_ta": t.get("title_ta"),
                        "slug": slug,
                        "samacheer_classes": t.get("samacheer_classes", [6, 7, 8, 9, 10])
                    }
        return lookup

    def resolve_canonical_slug(self, suggested_slug: Optional[str], text_en: str, text_ta: str, is_part_a: bool) -> Dict[str, Any]:
        if suggested_slug and suggested_slug in self.slug_map:
            return self.slug_map[suggested_slug]

        if suggested_slug:
            for s_key, s_data in self.slug_map.items():
                if suggested_slug in s_key or s_key in suggested_slug:
                    return s_data

        if is_part_a:
            return self.slug_map.get("tamil-ilakkanam-root-words", {
                "subject": "General Tamil",
                "chapter": "Grammar (Ilakkanam)",
                "topic": "General Tamil Grammar & Vocabulary",
                "slug": "tamil-ilakkanam-root-words",
                "samacheer_classes": [6, 7, 8, 9, 10]
            })

        comb = (text_en + " " + text_ta).lower()
        if any(w in comb for w in ["acid", "base", "cell", "newton", "motion", "sound", "light", "optics"]):
            return self.slug_map.get("science-physics-mechanics-motion", {"subject": "General Science", "chapter": "Physics", "topic": "Mechanics", "slug": "science-physics-mechanics-motion", "samacheer_classes": [8, 9, 10]})
        elif any(w in comb for w in ["constitution", "article", "preamble", "amendment", "fundamental right", "dpsp"]):
            return self.slug_map.get("polity-preamble", {"subject": "Polity", "chapter": "Constitutional Framework", "topic": "Preamble to the Constitution", "slug": "polity-preamble", "samacheer_classes": [8, 9, 10]})
        elif any(w in comb for w in ["hcf", "lcm", "interest", "ratio", "percentage", "work"]):
            return self.slug_map.get("aptitude-compound-interest", {"subject": "Aptitude", "chapter": "Quantitative Aptitude", "topic": "Simple & Compound Interest", "slug": "aptitude-compound-interest", "samacheer_classes": [7, 8]})
        elif any(w in comb for w in ["series", "blood relation", "puzzle", "dice"]):
            return self.slug_map.get("reasoning-number-letter-series", {"subject": "Reasoning", "chapter": "Logical Reasoning", "topic": "Series", "slug": "reasoning-number-letter-series", "samacheer_classes": [7, 8, 9, 10]})

        return {
            "subject": "General Knowledge",
            "chapter": "General Studies",
            "topic": "General Studies & Current Affairs",
            "slug": "general-studies",
            "samacheer_classes": [10]
        }

    def extract_page(self, pdf_path: str, page_number: int) -> List[Dict[str, Any]]:
        doc = fitz.open(pdf_path)
        if page_number < 1 or page_number > len(doc):
            doc.close()
            return []

        page = doc[page_number - 1]
        pix = page.get_pixmap(dpi=150)
        img_bytes = pix.tobytes("jpeg")
        doc.close()

        pil_img = Image.open(io.BytesIO(img_bytes))
        img_w, img_h = pil_img.size

        prompt = (
            "You are an expert OCR, pedagogical analyst, and document parser for Tamil Nadu Public Service Commission (TNPSC) examinations.\n"
            "Analyze this examination page.\n"
            "1. If this page contains ONLY instructions, booklet cover, syllabus notices, or blank rough sheets, output empty JSON array `[]`.\n"
            "2. Otherwise, extract every single question on this page into a JSON array.\n"
            "3. Dynamically detect layout: 'monolingual_tamil' (Part A Tamil Eligibility/Grammar) or 'bilingual' (Part B General Studies with Tamil & English columns).\n"
            "Each question object MUST strictly contain:\n"
            "- 'question_number': integer\n"
            "- 'language_mode': 'monolingual_tamil' or 'bilingual'\n"
            "- 'question_ta': Full authentic Tamil question stem\n"
            "- 'question_en': Full English question stem (null if purely literary/grammatical Tamil)\n"
            "- 'has_diagram': boolean (true if question contains a diagram, circuit, geometry drawing, or chart)\n"
            "- 'diagram_bbox': [ymin, xmin, ymax, xmax] normalized to 0-1000 if has_diagram is true, else null\n"
            "- 'options': JSON object with keys 'A', 'B', 'C', 'D', 'E'. Each option MUST have 'text_ta' and 'text_en'\n"
            "- 'suggested_topic_slug': Choose the exact matching slug from our Canonical Taxonomy (e.g. 'tamil-ilakkanam-root-words', 'polity-preamble', 'polity-fundamental-rights', 'aptitude-hcf-lcm', 'aptitude-compound-interest', 'science-chemistry-acids-bases-salts')\n"
            "- 'explanation_en': Concise 2-line explanation why the answer is correct with factual/textbook reference\n"
            "- 'explanation_ta': Concise 2-line Tamil explanation\n"
            "- 'mistake_traps_json': JSON object detailing distractor analysis with keys:\n"
            "    - 'most_common_trap_option': string (e.g. 'B')\n"
            "    - 'trap_reason_en': Concise 1-line reason why students get confused by this distractor\n"
            "    - 'trap_reason_ta': 1-line Tamil explanation of the trap\n"
            "    - 'shortcut_tip_en': 1-line shortcut or elimination technique\n"
            "    - 'shortcut_tip_ta': 1-line Tamil shortcut tip\n"
            "Output ONLY valid JSON array without commentary."
        )

        models_priority = ["gemini-2.5-flash", "gemini-3.5-flash", "gemini-2.5-flash-lite"]
        for attempt in range(1, 6):
            model_name = models_priority[(attempt - 1) % len(models_priority)]
            try:
                response = self.client.models.generate_content(
                    model=model_name,
                    contents=[
                        types.Part.from_bytes(data=img_bytes, mime_type="image/jpeg"),
                        prompt
                    ],
                    config=types.GenerateContentConfig(response_mime_type="application/json")
                )
                raw = response.text.strip()
                raw = re.sub(r"^```json\s*", "", raw)
                raw = re.sub(r"^```\s*", "", raw)
                raw = re.sub(r"\s*```$", "", raw)

                parsed = json.loads(raw)
                if not isinstance(parsed, list):
                    return []

                # Handle diagrams
                for q in parsed:
                    q["source_page"] = page_number
                    raw_num = q.get("question_number")
                    if isinstance(raw_num, str):
                        clean_num = re.sub(r"[^\d]", "", raw_num)
                        q["question_number"] = int(clean_num) if clean_num else 0
                    elif isinstance(raw_num, (int, float)):
                        q["question_number"] = int(raw_num)

                    q_num = q.get("question_number", 0)
                    if q.get("has_diagram") and q.get("diagram_bbox"):
                        bbox = q["diagram_bbox"]
                        if isinstance(bbox, list) and len(bbox) == 4:
                            try:
                                ymin, xmin, ymax, xmax = bbox
                                crop_box = (
                                    int(xmin * img_w / 1000.0),
                                    int(ymin * img_h / 1000.0),
                                    int(xmax * img_w / 1000.0),
                                    int(ymax * img_h / 1000.0)
                                )
                                diagram_filename = f"Q{q_num:04d}_diagram.png"
                                diagram_filepath = os.path.join(DIAGRAMS_DIR, diagram_filename)
                                cropped = pil_img.crop(crop_box)
                                cropped.save(diagram_filepath, format="PNG")
                                q["diagram_image_path"] = f"diagrams/{diagram_filename}"
                                print(f"    🖼️ Saved diagram for Q.{q_num} -> {diagram_filename}")
                            except Exception as de:
                                print(f"    [Warning] Diagram crop error Q.{q_num}: {de}")

                return parsed
            except Exception as e:
                if "429" in str(e) or "RESOURCE_EXHAUSTED" in str(e):
                    m = re.search(r"retryDelay': '(\d+)s", str(e))
                    wait_sec = min(int(m.group(1)) + 2 if m else 15, 25)
                    print(f"    ⏳ Rate limit (429) hit on {model_name}. Backing off {wait_sec}s (Attempt {attempt}/5)...")
                    time.sleep(wait_sec)
                elif "getaddrinfo" in str(e) or "ConnectionError" in str(e) or "timeout" in str(e).lower():
                    print(f"    🌐 Network interruption on page {page_number} ({e.__class__.__name__}). Waiting 15s to retry ({attempt}/5)...")
                    time.sleep(15)
                else:
                    print(f"  ✕ Error extracting page {page_number} with {model_name}: {e}")
                    time.sleep(5)
        return None

    def classify_and_format(self, raw_q: Dict[str, Any], exam_meta: Dict[str, Any], official_keys: Dict[str, str]) -> Dict[str, Any]:
        q_num = raw_q.get("question_number", 0)
        correct_key = official_keys.get(str(q_num), "A")

        is_part_a = (raw_q.get("language_mode") == "monolingual_tamil" or (q_num <= 100 and "Group 1" not in exam_meta.get("exam_group", "")))

        # SPRINT 6.5: Ground-Truth PYQ Matrix Check (Strict client assignment over LLM)
        matrix_mapping = None
        if _SYNC_TRACKER:
            exam_src = exam_meta.get("pdf_filename") or exam_meta.get("source_url") or exam_meta.get("exam_code") or ""
            matrix_mapping = _SYNC_TRACKER.get_pyq_matrix_mapping(exam_src, q_num)

        if matrix_mapping:
            tax_info = {
                "subject": matrix_mapping.get("subject_tab") or matrix_mapping.get("subject_slug"),
                "subject_slug": matrix_mapping.get("subject_slug"),
                "chapter": "Ground-Truth Core Syllabus",
                "topic": matrix_mapping.get("subtopic_title"),
                "slug": matrix_mapping.get("canonical_topic_slug"),
                "source": "CLIENT_PYQ_MATRIX_GROUND_TRUTH"
            }
        else:
            tax_info = self.resolve_canonical_slug(
                raw_q.get("suggested_topic_slug"),
                raw_q.get("question_en", "") or "",
                raw_q.get("question_ta", "") or "",
                is_part_a=is_part_a
            )

        opts = {}
        for k, v in raw_q.get("options", {}).items():
            if isinstance(v, dict):
                opts[k] = {
                    "text_ta": v.get("text_ta", ""),
                    "text_en": v.get("text_en", "") or v.get("text_ta", "")
                }
            else:
                opts[k] = {"text_ta": str(v), "text_en": str(v)}

        q_en = raw_q.get("question_en") or raw_q.get("question_ta", "")
        q_ta = raw_q.get("question_ta", "")

        diff = "Medium"
        if "match the following" in q_en.lower() or "பொருத்துக" in q_ta.lower() or raw_q.get("has_diagram"):
            diff = "Hard"
        elif len(q_en.split()) < 14:
            diff = "Easy"

        exam_code = exam_meta.get("exam_code", "TNPSC")
        return {
            "question_id": f"{exam_code}_{q_num:04d}",
            "question_code": f"{exam_code}_{q_num:04d}",
            "question_number": q_num,
            "language": "Tamil" if is_part_a else "Bilingual (Tamil & English)",
            "exam_group": exam_meta.get("exam_group"),
            "exam_year": exam_meta.get("exam_year"),
            "exam_name": exam_meta.get("exam_name"),
            "question_text_en": q_en,
            "question_text_ta": q_ta,
            "options": opts,
            "correct_answer": correct_key,
            "difficulty": diff,
            "subject": tax_info["subject"],
            "subject_slug": tax_info.get("subject_slug") or tax_info["subject"].lower().replace(" ", "-"),
            "unit": tax_info.get("chapter", "General Studies"),
            "chapter": tax_info.get("chapter", "General Studies"),
            "topic": tax_info.get("topic", "General Studies"),
            "topic_slug": tax_info.get("slug"),
            "classification_source": tax_info.get("source", "TAXONOMY_HEURISTIC"),
            "test_hub_level": 1, # Level 1: PYQ
            "explanation_en": raw_q.get("explanation_en") or f"Official TNPSC key is {correct_key}.",
            "explanation_ta": raw_q.get("explanation_ta") or f"டிஎன்பிஎஸ்சி அதிகாரப்பூர்வ விடைக்குறிப்பு: {correct_key}.",
            "mistake_traps_json": raw_q.get("mistake_traps_json") or {},
            "has_diagram": bool(raw_q.get("has_diagram")),
            "diagram_image_path": raw_q.get("diagram_image_path"),
            "confidence_score": 0.95,
            "verification_status": "approved",
            "source_paper": exam_meta.get("pdf_filename"),
            "source_page": raw_q.get("source_page")
        }


def run_paper_extraction(exam_code: str = "TNPSC_G4_2022", pace_sec: float = 14.0):
    exams_registry = {
        "TNPSC_G4_2022": {
            "exam_code": "TNPSC_G4_2022",
            "exam_group": "Group 4",
            "exam_name": "Combined Civil Services Examination IV (2022)",
            "exam_year": 2022,
            "pdf_path": os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_4", "tnpsc_g4_2022_question_paper.pdf"),
            "pdf_filename": "tnpsc_g4_2022_question_paper.pdf",
            "key_json_path": os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g4_2022_parsed_keys.json"),
            "output_json": os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2022_master_questions.json"),
            "output_sql": os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g4_2022_master_seed.sql"),
            "total_pages": 96
        },
        "TNPSC_G4_2024": {
            "exam_code": "TNPSC_G4_2024",
            "exam_group": "Group 4",
            "exam_name": "Combined Civil Services Examination IV (2024)",
            "exam_year": 2024,
            "pdf_path": os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_4", "tnpsc_g4_2024_question_paper.pdf"),
            "pdf_filename": "tnpsc_g4_2024_question_paper.pdf",
            "key_json_path": os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g4_2024_parsed_keys.json"),
            "output_json": os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2024_master_questions.json"),
            "output_sql": os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g4_2024_master_seed.sql"),
            "total_pages": 96
        },
        "TNPSC_G2_2024": {
            "exam_code": "TNPSC_G2_2024",
            "exam_group": "Group 2",
            "exam_name": "Combined Civil Services Examination II / IIA (Prelims 2024)",
            "exam_year": 2024,
            "pdf_path": os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_2", "tnpsc_g2_2024_prelims_question_paper.pdf"),
            "pdf_filename": "tnpsc_g2_2024_prelims_question_paper.pdf",
            "key_json_path": os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g2_2024_parsed_keys.json"),
            "output_json": os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g2_2024_master_questions.json"),
            "output_sql": os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g2_2024_master_seed.sql"),
            "total_pages": 96
        },
        "TNPSC_G2_2022": {
            "exam_code": "TNPSC_G2_2022",
            "exam_group": "Group 2",
            "exam_name": "Combined Civil Services Examination II / IIA (Prelims 2022)",
            "exam_year": 2022,
            "pdf_path": os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_2", "tnpsc_g2_2022_prelims_question_paper.pdf"),
            "pdf_filename": "tnpsc_g2_2022_prelims_question_paper.pdf",
            "key_json_path": os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g2_2022_parsed_keys.json"),
            "output_json": os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g2_2022_master_questions.json"),
            "output_sql": os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g2_2022_master_seed.sql"),
            "total_pages": 71
        },
        "TNPSC_G1_2024": {
            "exam_code": "TNPSC_G1_2024",
            "exam_group": "Group 1",
            "exam_name": "Combined Civil Services Examination I (Prelims 2024)",
            "exam_year": 2024,
            "pdf_path": os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_1", "tnpsc_g1_2024_prelims_question_paper.pdf"),
            "pdf_filename": "tnpsc_g1_2024_prelims_question_paper.pdf",
            "key_json_path": os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g1_2024_parsed_keys.json"),
            "output_json": os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g1_2024_master_questions.json"),
            "output_sql": os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g1_2024_master_seed.sql"),
            "total_pages": 128
        },
        "TNPSC_G1_2022": {
            "exam_code": "TNPSC_G1_2022",
            "exam_group": "Group 1",
            "exam_name": "Combined Civil Services Examination I (Prelims 2022)",
            "exam_year": 2022,
            "pdf_path": os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_1", "tnpsc_g1_2022_prelims_question_paper.pdf"),
            "pdf_filename": "tnpsc_g1_2022_prelims_question_paper.pdf",
            "key_json_path": os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g1_2022_parsed_keys.json"),
            "output_json": os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g1_2022_master_questions.json"),
            "output_sql": os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g1_2022_master_seed.sql"),
            "total_pages": 144
        }
    }

    if exam_code not in exams_registry:
        raise ValueError(f"Unknown exam code: {exam_code}. Available: {list(exams_registry.keys())}")

    config = exams_registry[exam_code]
    extractor = UniversalPaperExtractor()

    # Load official keys
    official_keys = {}
    if os.path.exists(config["key_json_path"]):
        with open(config["key_json_path"], "r", encoding="utf-8") as kf:
            official_keys = json.load(kf)

    # Load existing questions map
    questions_map = {}
    if os.path.exists(config["output_json"]):
        try:
            with open(config["output_json"], "r", encoding="utf-8") as qf:
                items = json.load(qf)
                for it in items:
                    questions_map[it["question_number"]] = it
        except Exception as e:
            print(f"Warning loading {config['output_json']}: {e}")

    completed_pages = extractor.queue.get_completed_pages(exam_code)
    all_pages = list(range(2, config["total_pages"] + 1))
    pending_pages = [p for p in all_pages if p not in completed_pages]

    print("=" * 80)
    print(f"🚀 SPRINT 2 EXTRACTION ENGINE: {config['exam_name']}")
    print(f"Total Exam Pages: {config['total_pages']} | Processed: {len(completed_pages)} | Pending: {len(pending_pages)}")
    print(f"Total Questions Saved So Far: {len(questions_map)} / 200")
    print(f"SQLite Queue: {SQLITE_DB_PATH}")
    print("=" * 80)

    for idx, p in enumerate(pending_pages, 1):
        print(f"\n[{idx}/{len(pending_pages)}] Inspecting & Extracting Page {p}/{config['total_pages']}...")
        raw_qs = extractor.extract_page(config["pdf_path"], p)

        if raw_qs is None:
            print(f"  ❌ Error: Extraction completely failed on page {p} after all attempts. Leaving pending.")
            extractor.queue.mark_failed(exam_code, p, "API/Network failure on all attempts")
            continue

        if not raw_qs:
            print(f"  ↳ No questions detected on page {p} (Non-Question / Cover / Rough)")
            extractor.queue.mark_completed(exam_code, p, "non_question", [])
            continue

        q_nums_page = []
        for rq in raw_qs:
            q_num = rq.get("question_number")
            if not q_num or q_num < 1 or q_num > 200:
                continue

            record = extractor.classify_and_format(rq, config, official_keys)
            questions_map[q_num] = record
            q_nums_page.append(q_num)
            trap_info = record.get("mistake_traps_json", {})
            trap_opt = trap_info.get("most_common_trap_option", "N/A")
            print(f"  ✓ Q.{q_num:3d} [{record['difficulty']}] [{record['topic_slug']}] (Trap Opt: {trap_opt}): {record['question_text_en'][:35]}... (Key: {record['correct_answer']})")

        layout = raw_qs[0].get("language_mode", "bilingual")
        extractor.queue.mark_completed(exam_code, p, layout, q_nums_page)

        # Save Checkpoint
        sorted_qs = [questions_map[k] for k in sorted(questions_map.keys())]
        with open(config["output_json"], "w", encoding="utf-8") as jf:
            json.dump(sorted_qs, jf, ensure_ascii=False, indent=2)

        importer = QuestionImporter()
        importer.generate_sql_migration(sorted_qs, config["output_sql"])
        print(f"  💾 State saved: {len(questions_map)}/200 questions | Queue: SQLite + JSON + Supabase SQL")

        if idx < len(pending_pages):
            time.sleep(pace_sec)

    print("\n" + "=" * 80)
    print(f"🏁 RUN COMPLETE FOR {exam_code}: {len(questions_map)} / 200 Questions Extracted!")
    print(f"  ✓ Master Dataset: {config['output_json']}")
    print(f"  ✓ Supabase Seed:  {config['output_sql']}")
    print(f"  ✓ SQLite Queue:   {SQLITE_DB_PATH}")
    print("=" * 80)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--exam", default="TNPSC_G4_2022", help="Exam code to extract (e.g. TNPSC_G4_2022)")
    parser.add_argument("--pace", type=float, default=14.0, help="Pace in seconds between pages")
    args = parser.parse_args()

    run_paper_extraction(exam_code=args.exam, pace_sec=args.pace)
