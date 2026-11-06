import os
import sys
import json
import argparse

sys.path.insert(0, os.path.abspath(os.path.dirname(__file__)))

from collectors.textbook_collector import TextbookCollector
from collectors.tnpsc_collector import TNPSCCollector
from extractors.layout_extractor import TextbookLayoutExtractor
from processors.question_parser import QuestionParser
from validation.answer_validator import AnswerValidator
from classification.topic_classifier import TopicClassifier
from database.import_data import SyllabusImporter
from database.import_questions import QuestionImporter

def run_full_pipeline():
    print("=" * 80)
    print("🚀 ASPIRANT DATA PIPELINE: Full End-to-End Processing")
    print("1. Track Sources -> 2. Extract Syllabus -> 3. Extract Questions ->")
    print("4. Validate Answer Keys -> 5. Classify against Syllabus -> 6. Supabase Export")
    print("=" * 80)

    # 1. Source Tracking
    print("\n[Step 1/6] Validating Source Trackers...")
    tb_collector = TextbookCollector()
    tnpsc_collector = TNPSCCollector()
    print(f"  ✓ Textbooks Catalogued: {len(tb_collector.load_tracker())}")
    print(f"  ✓ Exam Papers Catalogued: {len(tnpsc_collector.load_tracker())}")

    # 2. Extract Textbook Structure
    print("\n[Step 2/6] Extracting Full Official Textbook Structure (All 23 Units)...")
    from extractors.official_textbook_parser import OfficialTextbookParser
    real_parser = OfficialTextbookParser()
    syllabus = real_parser.build_complete_syllabus()

    output_json_path = "aspirant-data/extracted/std10_science_complete_real_syllabus.json"
    os.makedirs(os.path.dirname(output_json_path), exist_ok=True)
    with open(output_json_path, "w", encoding="utf-8") as f:
        json.dump(syllabus, f, ensure_ascii=False, indent=2)

    total_chapters = len(syllabus["chapters"])
    total_topics = sum(len(c["topics"]) for c in syllabus["chapters"])
    print(f"  ✓ Extracted {total_chapters} Chapters with {total_topics} Topics from official curriculum.")
    print(f"  ✓ Saved complete structured hierarchy to: {output_json_path}")

    # 3. Import Syllabus to Supabase
    print("\n[Step 3/6] Generating Supabase Syllabus Migration...")
    syllabus_importer = SyllabusImporter()
    syllabus_sql_path = "aspirant-data/cleaned/supabase_syllabus_seed.sql"
    syllabus_importer.generate_sql_migration(syllabus, syllabus_sql_path)
    print(f"  ✓ Saved syllabus migration: {syllabus_sql_path}")

    # 4. Extract Questions & Validate Keys
    print("\n[Step 4/6] Parsing TNPSC Exam Paper & Reconciling Official Answer Keys...")
    paper_path = "aspirant-data/sources/tnpsc/group_4/tnpsc_g4_2024_gs_sample.txt"
    key_path = "aspirant-data/sources/tnpsc/group_4/tnpsc_g4_2024_gs_key_sample.txt"

    with open(paper_path, "r", encoding="utf-8") as f:
        paper_text = f.read()
    with open(key_path, "r", encoding="utf-8") as f:
        key_text = f.read()

    # Validate official keys
    validator = AnswerValidator()
    parsed_keys = validator.parse_key_text(key_text)
    print(f"  ✓ Parsed {len(parsed_keys)} Official Answer Keys.")

    # Parse questions
    q_parser = QuestionParser(exam_group="Group 4", exam_year=2024)
    simple_keys = {k: v["final_option"] for k, v in parsed_keys.items()}
    raw_questions = q_parser.parse_text(paper_text, source_page=1, answer_keys=simple_keys)
    questions = validator.validate_question_batch(raw_questions, parsed_keys)
    print(f"  ✓ Extracted & Key-Matched {len(questions)} Bilingual Questions.")

    # 5. Classify Questions against Master Syllabus
    print("\n[Step 5/6] Running Multi-Level Syllabus Classification...")
    classifier = TopicClassifier(use_embeddings=False)
    classifier.build_index_from_syllabus(syllabus)

    for q in questions:
        classifier.classify_question(q, top_k=3)
        sugg = q.get("suggested_classification", {})
        print(f"  [{q['question_code']}] Q.{q['question_number']}: {q['question_text_en'][:40]}...")
        print(f"     ↳ Standard: {sugg.get('standard') or 'N/A'} | Subject: {sugg.get('subject')}")
        print(f"     ↳ Topic: {sugg.get('topic')}")
        print(f"     ↳ Confidence: {sugg.get('confidence_score', 0)*100:.1f}% | Verification: {q['verification_status']}")

    # Save classified questions JSON
    classified_json_path = "aspirant-data/classified/classified_questions.json"
    os.makedirs(os.path.dirname(classified_json_path), exist_ok=True)
    with open(classified_json_path, "w", encoding="utf-8") as f:
        json.dump(questions, f, ensure_ascii=False, indent=2)
    print(f"  ✓ Saved classified questions to: {classified_json_path}")

    # 6. Import Questions to Supabase
    print("\n[Step 6/6] Generating Supabase Question Bank & Topic Mapping Migration...")
    q_importer = QuestionImporter()
    q_sql_path = "aspirant-data/cleaned/supabase_questions_seed.sql"
    q_importer.generate_sql_migration(questions, q_sql_path)
    print(f"  ✓ Saved questions migration: {q_sql_path}")

    # Update Trackers
    tnpsc_collector.update_stage_status("SRC_TNPSC_G4_2024_GS", "extraction", "Extracted")
    tnpsc_collector.update_stage_status("SRC_TNPSC_G4_2024_GS", "review", "Pending Review")
    print(f"  ✓ Updated tracker: SRC_TNPSC_G4_2024_GS -> Extracted / Pending Review.")

    print("\n" + "=" * 80)
    print("✅ Full Pipeline Successfully Executed!")
    print("================================================================================")

def main():
    parser = argparse.ArgumentParser(description="Aspirant Educational Data Pipeline CLI")
    parser.add_argument("command", nargs="?", default="all", choices=["all", "pilot"], help="Pipeline task to run")
    args = parser.parse_args()

    run_full_pipeline()

if __name__ == "__main__":
    main()
