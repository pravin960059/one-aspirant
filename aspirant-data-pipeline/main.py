import os
import sys
import json
import argparse

# Add pipeline root to path
sys.path.insert(0, os.path.abspath(os.path.dirname(__file__)))

from collectors.textbook_collector import TextbookCollector
from collectors.tnpsc_collector import TNPSCCollector
from extractors.layout_extractor import TextbookLayoutExtractor
from database.import_data import SyllabusImporter
from database.supabase_client import SupabaseClientWrapper

def run_pilot():
    print("=" * 80)
    print("🎓 ASPIRANT DATA PIPELINE: Step 1 Pilot Execution")
    print("1. Collect & Track Sources -> 2. Extract Structure -> 3. Import Syllabus to Supabase")
    print("=" * 80)

    # -------------------------------------------------------------
    # 1. TEXTBOOK & TNPSC COLLECTOR
    # -------------------------------------------------------------
    print("\n[Component 1/3] Running Textbook & TNPSC Collectors...")
    tb_collector = TextbookCollector()
    tb_rows = tb_collector.load_tracker()
    print(f"  ✓ Textbook Tracker Loaded: {len(tb_rows)} catalogued entries.")
    for r in tb_rows[:3]:
        print(f"    - [{r['source_id']}] Std {r['standard']} {r['subject']} ({r['medium']}) -> Status: {r['collection_status']}")

    tnpsc_collector = TNPSCCollector()
    tnpsc_rows = tnpsc_collector.load_tracker()
    print(f"  ✓ TNPSC Papers Tracker Loaded: {len(tnpsc_rows)} catalogued entries.")
    for r in tnpsc_rows[:2]:
        print(f"    - [{r['source_id']}] {r['exam_group']} {r['exam_year']} ({r['paper_name']}) -> Status: {r['collection_status']}")

    # -------------------------------------------------------------
    # 2. TEXTBOOK STRUCTURE EXTRACTOR
    # -------------------------------------------------------------
    print("\n[Component 2/3] Extracting Textbook Structure (Standard 10 Science)...")
    sample_en_path = "aspirant-data/sources/textbooks/standard_10/science/english/std10_science_en_sample.txt"
    with open(sample_en_path, "r", encoding="utf-8") as f:
        sample_text = f.read()

    pages = [
        {"page_number": 1, "raw_text": sample_text}
    ]

    extractor = TextbookLayoutExtractor()
    extracted_structure = extractor.parse_textbook_structure(
        pages=pages,
        standard=10,
        subject="Science",
        medium="English"
    )

    output_json_path = "aspirant-data/extracted/std10_science_structure.json"
    os.makedirs(os.path.dirname(output_json_path), exist_ok=True)
    with open(output_json_path, "w", encoding="utf-8") as f:
        json.dump(extracted_structure, f, ensure_ascii=False, indent=2)

    total_chapters = len(extracted_structure["chapters"])
    total_topics = sum(len(ch["topics"]) for ch in extracted_structure["chapters"])
    total_concepts = sum(len(t["concepts"]) for ch in extracted_structure["chapters"] for t in ch["topics"])

    print(f"  ✓ Successfully extracted: {total_chapters} Chapters, {total_topics} Topics, {total_concepts} Concepts.")
    print(f"  ✓ Saved structured hierarchy to: {output_json_path}")

    # -------------------------------------------------------------
    # 3. SUPABASE SYLLABUS IMPORTER
    # -------------------------------------------------------------
    print("\n[Component 3/3] Preparing Supabase Database Migration...")
    importer = SyllabusImporter()
    output_sql_path = "aspirant-data/cleaned/supabase_syllabus_seed.sql"
    importer.generate_sql_migration(extracted_structure, output_sql_path)
    print(f"  ✓ Saved ready-to-run Supabase SQL migration to: {output_sql_path}")

    # Update tracker status
    tb_collector.update_stage_status("SRC_TB_STD10_SCI_EN_2024", "extraction", "Extracted")
    tb_collector.update_stage_status("SRC_TB_STD10_SCI_EN_2024", "import", "Ready")
    print(f"  ✓ Updated tracker extraction status for SRC_TB_STD10_SCI_EN_2024 -> Extracted.")

    print("\n" + "=" * 80)
    print("✅ Step 1 Pilot successfully verified all three components!")
    print("=" * 80)

def main():
    parser = argparse.ArgumentParser(description="Aspirant Educational Data Pipeline CLI")
    parser.add_argument("command", choices=["pilot", "collect", "extract", "import"], help="Pipeline action to execute")
    args = parser.parse_args()

    if args.command == "pilot":
        run_pilot()

if __name__ == "__main__":
    if len(sys.argv) == 1:
        run_pilot()
    else:
        main()
