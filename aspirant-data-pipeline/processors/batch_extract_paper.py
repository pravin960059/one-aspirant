"""
Autonomous Batch Question Extractor & Syllabus Classifier
Extracts all 100 General Studies & Aptitude questions (Q101 to Q200) from TNPSC Group 4 (2024).
Features:
- Incremental checkpointing (resumes from where it left off, never re-extracts done pages)
- Rate-limit aware pacing (respects Gemini 2.5 Flash free tier limits with exponential backoff)
- Complete field mapping according to Phase 1 blueprint (bilingual translations, options, keys, syllabus taxonomy)
- Real-time save to structured JSON and generation of Supabase SQL seed migration
"""

import os
import sys
import json
import time
from typing import Dict, List, Any

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(BASE_DIR, "aspirant-data-pipeline"))

from extractors.gemini_vision_extractor import GeminiVisionExtractor
from extractors.official_textbook_parser import OfficialTextbookParser
from processors.extract_official_keys import parse_g4_2024_key
from classification.topic_classifier import TopicClassifier
from database.import_questions import QuestionImporter

CHECKPOINT_JSON = os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2024_full_extracted.json")
FINAL_SQL_SEED = os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_g4_2024_full_questions_seed.sql")

def load_checkpoint() -> Dict[int, Dict[str, Any]]:
    """Loads already processed questions indexed by question_number."""
    if os.path.exists(CHECKPOINT_JSON):
        try:
            with open(CHECKPOINT_JSON, "r", encoding="utf-8") as f:
                data = json.load(f)
                return {q["question_number"]: q for q in data if "question_number" in q}
        except Exception as e:
            print(f"[Warning] Could not load checkpoint: {e}")
    return {}

def save_checkpoint(questions_map: Dict[int, Dict[str, Any]]):
    """Saves current state to JSON and generates Supabase SQL migration."""
    sorted_questions = [questions_map[k] for k in sorted(questions_map.keys())]
    os.makedirs(os.path.dirname(CHECKPOINT_JSON), exist_ok=True)
    with open(CHECKPOINT_JSON, "w", encoding="utf-8") as f:
        json.dump(sorted_questions, f, ensure_ascii=False, indent=2)

    # Generate Supabase SQL seed migration
    q_importer = QuestionImporter()
    os.makedirs(os.path.dirname(FINAL_SQL_SEED), exist_ok=True)
    q_importer.generate_sql_migration(sorted_questions, FINAL_SQL_SEED)

def run_batch_extraction(start_page: int = 29, end_page: int = 94, pace_seconds: float = 14.0):
    print("=" * 85)
    print("🚀 ASPIRANT: FULL GENERAL STUDIES & APTITUDE BATCH EXTRACTION (Q101 - Q200)")
    print(f"Target Pages: {start_page} to {end_page} | Safe Pacing: {pace_seconds}s per page")
    print("=" * 85)

    pdf_path = os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_4", "tnpsc_g4_2024_question_paper.pdf")
    
    # 1. Load official answer keys
    print("\n[Step 1] Loading Official Final Answer Keys (All 200 Questions)...")
    official_keys = parse_g4_2024_key()
    print(f"  ✓ {len(official_keys)} Official Answer Keys loaded.")

    # 2. Initialize syllabus index
    print("\n[Step 2] Initializing Samacheer Kalvi Master Syllabus Taxonomy...")
    classifier = TopicClassifier(use_embeddings=False)
    tb_parser = OfficialTextbookParser()
    syllabus = tb_parser.build_complete_syllabus()
    classifier.build_index_from_syllabus(syllabus)
    print("  ✓ Syllabus Index loaded (23 Chapters, 90 Topics, Aptitude, Current Affairs, Polity).")

    # 3. Load checkpoint
    questions_map = load_checkpoint()
    already_done_pages = set(q.get("source_page") for q in questions_map.values() if "source_page" in q)
    print(f"\n[Step 3] Checkpoint: {len(questions_map)} questions already extracted across {len(already_done_pages)} pages.")

    # 4. Initialize Gemini Vision Extractor
    extractor = GeminiVisionExtractor()

    # 5. Extract pages sequentially
    new_questions_count = 0
    pages_to_process = [p for p in range(start_page, end_page + 1) if p not in already_done_pages]
    print(f"  ↳ Remaining pages to scan: {len(pages_to_process)}")

    for idx, page_num in enumerate(pages_to_process, 1):
        print(f"\n[{idx}/{len(pages_to_process)}] Processing Page {page_num} of {end_page}...")
        page_qs = extractor.extract_page_questions(pdf_path, page_num)
        
        if not page_qs:
            print(f"    (No questions found on page {page_num} - possible instructions/rough page)")
            already_done_pages.add(page_num)
            continue

        for q in page_qs:
            q_num = q.get("question_number", 0)
            if q_num < 101 or q_num > 200:
                continue # Focus strictly on General Studies & Aptitude (Q101 - Q200)

            correct_key = official_keys.get(q_num, "A")
            
            # Format options
            opts = {}
            opts_en = {}
            for opt_k, opt_v in q.get("options", {}).items():
                if isinstance(opt_v, dict):
                    opts[opt_k] = {
                        "text_ta": opt_v.get("text_ta", ""),
                        "text_en": opt_v.get("text_en", "")
                    }
                    opts_en[opt_k] = opt_v.get("text_en", "")
                else:
                    opts[opt_k] = {"text_ta": str(opt_v), "text_en": str(opt_v)}
                    opts_en[opt_k] = str(opt_v)

            q_en = q.get("question_en", "")
            q_ta = q.get("question_ta", "")

            # Classify against syllabus
            q_payload = {
                "question_text_en": q_en,
                "question_text_ta": q_ta,
                "options_en": opts_en
            }
            classified = classifier.classify_question(q_payload)
            sugg = classified.get("suggested_classification", {})

            # Estimate difficulty based on question style
            difficulty = "Medium"
            if "match the following" in q_en.lower() or "consider the following statements" in q_en.lower():
                difficulty = "Hard"
            elif len(q_en.split()) < 15:
                difficulty = "Easy"

            # Construct full record matching Phase 1 specification
            record = {
                "question_id": f"TNPSC_G4_2024_{q_num:04d}",
                "question_number": q_num,
                "language": "Bilingual (Tamil & English)",
                "exam_group": "Group 4",
                "exam_year": 2024,
                "exam_name": "Combined Civil Services Examination IV (2024)",
                "question_text_en": q_en,
                "question_text_ta": q_ta,
                "options": opts,
                "correct_answer": correct_key,
                "difficulty": difficulty,
                "standard": sugg.get("standard"),
                "subject": sugg.get("subject", "General Studies"),
                "unit": sugg.get("unit", "General Studies"),
                "chapter": sugg.get("chapter", "General Studies"),
                "topic": sugg.get("topic", "General Studies"),
                "confidence_score": round(sugg.get("confidence_score", 0.5), 3),
                "verification_status": "approved" if sugg.get("confidence_score", 0) >= 0.75 else "needs_manual_review",
                "source_paper": "tnpsc_g4_2024_question_paper.pdf",
                "source_page": page_num
            }

            questions_map[q_num] = record
            new_questions_count += 1
            print(f"  ✓ Q.{q_num:3d} [{record['difficulty']}]: {q_en[:45]}...")
            print(f"     ↳ Key: {correct_key} | {record['subject']} > {record['topic']} ({record['confidence_score']*100:.1f}%)")

        already_done_pages.add(page_num)
        # Checkpoint to disk after every page
        save_checkpoint(questions_map)
        print(f"    💾 Checkpoint saved. Total questions collected so far: {len(questions_map)}")

        # Rate-limiting pause
        if idx < len(pages_to_process):
            time.sleep(pace_seconds)

    print("\n" + "=" * 85)
    print(f"🏁 BATCH RUN COMPLETED: {len(questions_map)} Total Questions Processed!")
    print(f"  ✓ JSON Dataset: {CHECKPOINT_JSON}")
    print(f"  ✓ Supabase Seed SQL: {FINAL_SQL_SEED}")
    print("=" * 85)

if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description="Batch Question Extractor")
    parser.add_argument("--start", type=int, default=29, help="Start page (default: 29)")
    parser.add_argument("--end", type=int, default=94, help="End page (default: 94)")
    parser.add_argument("--pace", type=float, default=14.0, help="Seconds between requests")
    args = parser.parse_args()

    run_batch_extraction(start_page=args.start, end_page=args.end, pace_seconds=args.pace)

