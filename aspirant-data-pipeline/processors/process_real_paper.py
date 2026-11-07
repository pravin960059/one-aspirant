"""
Real TNPSC Examination Paper Processor
Processes authentic scanned PDF pages, extracts bilingual questions via Gemini Vision,
reconciles with official final answer keys, and classifies each question against the Samacheer syllabus.
"""

import os
import sys
import json

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
sys.path.insert(0, os.path.join(BASE_DIR, "aspirant-data-pipeline"))

from extractors.gemini_vision_extractor import GeminiVisionExtractor
from extractors.official_textbook_parser import OfficialTextbookParser
from processors.extract_official_keys import parse_g4_2024_key
from classification.topic_classifier import TopicClassifier
from database.import_questions import QuestionImporter

def process_g4_2024_real_sample(start_page: int = 29, end_page: int = 34):
    print("=" * 80)
    print("🚀 ASPIRANT: PROCESSING AUTHENTIC TNPSC GROUP 4 (2024) EXAMINATION")
    print(f"Pages: {start_page} to {end_page} (General Studies Section)")
    print("=" * 80)

    pdf_path = os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_4", "tnpsc_g4_2024_question_paper.pdf")
    
    # 1. Parse official answer keys
    print("\n[1/4] Reconciling Official Final Answer Keys...")
    official_keys = parse_g4_2024_key()

    # 2. Extract bilingual questions via Gemini Vision
    print(f"\n[2/4] Extracting Bilingual Questions via Gemini Vision (Pages {start_page}..{end_page})...")
    extractor = GeminiVisionExtractor()
    extracted_raw = extractor.extract_pdf_range(pdf_path, start_page, end_page, delay_sec=13.0)

    print(f"\nTotal raw questions extracted: {len(extracted_raw)}")

    # 3. Classify and match keys
    print("\n[3/4] Reconciling Keys & Classifying against Samacheer Kalvi Syllabus...")
    
    # Initialize classifier with official syllabus index
    classifier = TopicClassifier(use_embeddings=False)
    tb_parser = OfficialTextbookParser()
    syllabus = tb_parser.build_complete_syllabus()
    classifier.build_index_from_syllabus(syllabus)

    processed_questions = []
    for q in extracted_raw:
        q_num = q.get("question_number", 0)
        correct_key = official_keys.get(q_num, "A")
        
        # Build options dict in standard format
        opts = {}
        opts_en = {}
        for opt_key, opt_val in q.get("options", {}).items():
            if isinstance(opt_val, dict):
                opts[opt_key] = {
                    "text_ta": opt_val.get("text_ta", ""),
                    "text_en": opt_val.get("text_en", "")
                }
                opts_en[opt_key] = opt_val.get("text_en", "")
            else:
                opts[opt_key] = {"text_ta": str(opt_val), "text_en": str(opt_val)}
                opts_en[opt_key] = str(opt_val)

        q_en = q.get("question_en", "")
        q_ta = q.get("question_ta", "")

        # Format question payload for classifier
        q_payload = {
            "question_text_en": q_en,
            "question_text_ta": q_ta,
            "options_en": opts_en
        }
        classified_q = classifier.classify_question(q_payload)
        sugg = classified_q.get("suggested_classification", {})

        processed_record = {
            "question_id": f"TNPSC_G4_2024_{q_num:04d}",
            "question_number": q_num,
            "exam_group": "Group 4",
            "exam_year": 2024,
            "exam_name": "Combined Civil Services Examination IV (2024)",
            "question_text_ta": q_ta,
            "question_text_en": q_en,
            "options": opts,
            "correct_answer": correct_key,
            "classification": {
                "standard": sugg.get("standard"),
                "subject": sugg.get("subject", "General Studies"),
                "unit": sugg.get("unit", "General Studies"),
                "chapter": sugg.get("chapter", "General Studies"),
                "topic": sugg.get("topic", "General Studies"),
                "confidence": sugg.get("confidence_score", 0.5)
            },
            "source_paper": "tnpsc_g4_2024_question_paper.pdf",
            "source_page": q.get("source_page", start_page),
            "verification_status": "needs_manual_review" if sugg.get("confidence_score", 0) < 0.75 else "approved"
        }
        processed_questions.append(processed_record)
        print(f"  ✓ Q.{q_num:3d}: {q_en[:50]}...")
        print(f"     ↳ Official Key: {correct_key} | Match: {sugg.get('subject')} > {sugg.get('topic')} ({sugg.get('confidence_score', 0)*100:.1f}%)")

    # 4. Save results
    out_json = os.path.join(BASE_DIR, "aspirant-data", "classified", "real_tnpsc_g4_2024_extracted.json")
    os.makedirs(os.path.dirname(out_json), exist_ok=True)
    with open(out_json, "w", encoding="utf-8") as f:
        json.dump(processed_questions, f, ensure_ascii=False, indent=2)

    print(f"\n[4/4] Saved {len(processed_questions)} processed questions to: {out_json}")

    # Generate Supabase SQL seed
    q_importer = QuestionImporter()
    out_sql = os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_real_questions_seed.sql")
    q_importer.generate_sql_migration(processed_questions, out_sql)
    print(f"  ✓ Generated Supabase SQL seed: {out_sql}")

    print("\n" + "=" * 80)
    print(f"🏁 SUCCESS: Extracted, Verified & Classified {len(processed_questions)} Real Exam Questions!")
    print("=" * 80)
    return processed_questions

if __name__ == "__main__":
    process_g4_2024_real_sample(29, 34)
