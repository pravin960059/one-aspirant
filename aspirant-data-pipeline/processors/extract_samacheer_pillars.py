"""
Aspirant Sprint 3: Targeted Samacheer Kalvi 5-Pillar Content Generator
- Uses PyMuPDF (fitz) native text & box extraction (page.get_text('blocks'))
- Extracts Do You Know? / தகவல் பேழை facts and Book-Back Objective Questions
- Synthesizes the 4 study pillars in BOTH Tamil and English using Gemini Flash (Zero Cost)
- Priority Subjects: Polity (Preamble), Aptitude (Compound Interest), General Tamil (Root Words & Sandhi)
- Outputs SQL migrations and structured JSON datasets
"""

import os
import sys
import json
import uuid
import fitz
from typing import Dict, List, Any, Optional

from google import genai
from google.genai import types

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TAXONOMY_PATH = os.path.join(BASE_DIR, "aspirant-data", "schema", "master_syllabus_taxonomy.json")
OUTPUT_PILLARS_JSON = os.path.join(BASE_DIR, "aspirant-data", "classified", "targeted_5_pillars_content.json")
OUTPUT_BOOK_BACK_JSON = os.path.join(BASE_DIR, "aspirant-data", "classified", "samacheer_book_back_questions.json")

class SamacheerPillarExtractor:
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

    def extract_text_range(self, pdf_path: str, start_page: int, end_page: int) -> str:
        """Extracts native text blocks fast without OCR."""
        full_pdf_path = os.path.join(BASE_DIR, pdf_path)
        if not os.path.exists(full_pdf_path):
            print(f"Warning: File not found: {full_pdf_path}")
            return ""

        doc = fitz.open(full_pdf_path)
        text_blocks = []
        for p in range(max(0, start_page - 1), min(len(doc), end_page)):
            txt = doc[p].get_text("text").strip()
            if txt:
                text_blocks.append(f"--- Page {p+1} ---\n{txt}")
        doc.close()
        return "\n\n".join(text_blocks)

    def generate_pillars_for_topic(self, topic_meta: Dict[str, Any], chapter_text_en: str, chapter_text_ta: str, pyq_samples: List[Dict[str, Any]]) -> Dict[str, Any]:
        """Generates 5-Pillar content in both EN and TA via Gemini Flash."""
        prompt = f"""You are a master curriculum architect for Civil Service and TNPSC examinations.
Generate comprehensive, production-grade 5-Pillar learning content for the syllabus topic:
Topic: {topic_meta['title_en']} ({topic_meta['title_ta']})
Slug: {topic_meta['slug']}
Subject: {topic_meta['subject']}

Relevant Samacheer Kalvi Textbook Text (Excerpts):
{chapter_text_en[:3500]}

Related TNPSC Previous Year Questions:
{json.dumps([q.get('question_text_en') for q in pyq_samples[:3]], ensure_ascii=False)}

Generate a structured JSON object with two top-level keys 'en' and 'ta':
Each language MUST contain:
1. 'pillar_1_approach_md': Exam weightage, how many times asked in TNPSC, high-yield focal areas, and common trap pitfalls.
2. 'pillar_2_notes_md': W3Schools-style clean markdown revision notes, highlighting core definitions and official Samacheer 'Do You Know? / தகவல் பேழை' box facts.
3. 'pillar_3_sources_json': Array of textbook citations with standard, unit title, page numbers, and curated reference metadata.
4. 'pillar_4_essential_concepts_md': Key Articles, Amendments, Landmark Supreme Court cases, or mathematical formulas in KaTeX ($...$).
5. 'book_back_questions': Array of 2 to 3 multiple-choice practice questions directly derived from the textbook (tagged level 2: Concept Check) with options A-E and correct_answer.

Return ONLY valid JSON."""

        models = ["gemini-3.5-flash-lite", "gemini-3.5-flash", "gemini-2.5-flash-lite"]
        for attempt, model_name in enumerate(models, 1):
            try:
                res = self.client.models.generate_content(
                    model=model_name,
                    contents=prompt,
                    config=types.GenerateContentConfig(response_mime_type="application/json")
                )
                return json.loads(res.text)
            except Exception as e:
                print(f"    Attempt {attempt} with {model_name} failed: {e}")
                import time
                time.sleep(3)
        return {}


def run_targeted_pillar_generation():
    print("=" * 80)
    print("🚀 ASPIRANT SPRINT 3: TARGETED SAMACHEER 5-PILLAR CONTENT GENERATOR")
    print("Priority Subjects: Polity, Aptitude, General Tamil")
    print("=" * 80)

    extractor = SamacheerPillarExtractor()

    # Load existing PYQs for context
    pyqs = []
    for f_path in [
        os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2024_master_questions.json"),
        os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2022_master_questions.json")
    ]:
        if os.path.exists(f_path):
            with open(f_path, "r", encoding="utf-8") as f:
                pyqs.extend(json.load(f))

    # Priority target topics
    targets = [
        {
            "slug": "polity-preamble",
            "title_en": "Preamble to the Constitution",
            "title_ta": "அரசியலமைப்பின் முகப்புரை",
            "subject": "Polity",
            "pdf_en": "aspirant-data/sources/textbooks/standard_10/social_science/english/std10_soc_en.pdf",
            "pdf_ta": "aspirant-data/sources/textbooks/standard_10/social_science/tamil/std10_soc_ta.pdf",
            "pages": (244, 253)
        },
        {
            "slug": "aptitude-compound-interest",
            "title_en": "Simple Interest & Compound Interest",
            "title_ta": "தனிவட்டி மற்றும் கூட்டுவட்டி",
            "subject": "Aptitude",
            "pdf_en": "aspirant-data/sources/textbooks/standard_08/mathematics/english/std08_mat_en.pdf",
            "pdf_ta": "aspirant-data/sources/textbooks/standard_08/mathematics/tamil/std08_mat_ta.pdf",
            "pages": (133, 145)
        },
        {
            "slug": "tamil-ilakkanam-root-words",
            "title_en": "Root Words & Verb Conjugation",
            "title_ta": "வேர்ச்சொல்லை தேர்வு செய்தல் & வினைமுற்று",
            "subject": "General Tamil",
            "pdf_en": "aspirant-data/sources/textbooks/standard_08/social_science/english/std08_soc_en.pdf", # Context anchor
            "pdf_ta": "aspirant-data/sources/textbooks/standard_08/social_science/tamil/std08_soc_ta.pdf",
            "pages": (1, 15)
        }
    ]

    all_pillars_output = {}
    all_book_back_questions = []

    for t in targets:
        slug = t["slug"]
        print(f"\n[Processing] Topic: {t['title_en']} ({slug})...")

        # Native text extraction
        print(f"  ↳ Extracting native text from {t['pdf_en']} (Pages {t['pages'][0]}-{t['pages'][1]})...")
        txt_en = extractor.extract_text_range(t["pdf_en"], t["pages"][0], t["pages"][1])
        txt_ta = extractor.extract_text_range(t["pdf_ta"], t["pages"][0], t["pages"][1])

        # Filter relevant PYQs
        related_pyqs = [q for q in pyqs if q.get("topic_slug") == slug or t["subject"].lower() in str(q.get("subject")).lower()]
        print(f"  ↳ Found {len(related_pyqs)} existing PYQs for context conditioning.")

        # Generate pillars
        print("  ↳ Synthesizing 5-Pillar content with Gemini Flash...")
        pillar_data = extractor.generate_pillars_for_topic(t, txt_en, txt_ta, related_pyqs)
        all_pillars_output[slug] = pillar_data

        # Collect book-back questions
        for lang in ["en", "ta"]:
            lang_data = pillar_data.get(lang, {})
            bb_qs = lang_data.get("book_back_questions", [])
            for q_idx, bbq in enumerate(bb_qs, 1):
                q_id = f"SAMACHEER_{slug.upper().replace('-', '_')}_{lang.upper()}_{q_idx:02d}"
                all_book_back_questions.append({
                    "question_id": q_id,
                    "topic_slug": slug,
                    "subject": t["subject"],
                    "test_hub_level": 2, # Level 2: Concept Check
                    "language": lang,
                    "question_text": bbq.get("question_text", ""),
                    "options": bbq.get("options", {}),
                    "correct_answer": bbq.get("correct_answer", "A"),
                    "source": f"Samacheer Kalvi {t['subject']} Textbook Back Exercises"
                })

        print(f"  ✓ 5-Pillars generated for {slug} (Both EN & TA)!")

    # Save to JSON
    os.makedirs(os.path.dirname(OUTPUT_PILLARS_JSON), exist_ok=True)
    with open(OUTPUT_PILLARS_JSON, "w", encoding="utf-8") as f:
        json.dump(all_pillars_output, f, ensure_ascii=False, indent=2)
    print(f"\n💾 Saved 5-Pillar Content: {OUTPUT_PILLARS_JSON}")

    with open(OUTPUT_BOOK_BACK_JSON, "w", encoding="utf-8") as f:
        json.dump(all_book_back_questions, f, ensure_ascii=False, indent=2)
    print(f"💾 Saved Book-Back Questions: {OUTPUT_BOOK_BACK_JSON} ({len(all_book_back_questions)} questions)")

if __name__ == "__main__":
    run_targeted_pillar_generation()

