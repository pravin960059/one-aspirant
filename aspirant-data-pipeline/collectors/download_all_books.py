import os
import sys
import json
import csv
import hashlib
import requests
from typing import List, Dict, Any

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TRACKER_CSV = os.path.join(BASE_DIR, "aspirant-data", "tracker", "textbooks_tracker.csv")
CATALOG_JSON = os.path.join(BASE_DIR, "aspirant-data", "tracker", "discovered_books_catalog.json")

# Master mapping for Standards 6 to 10 core curriculum
MASTER_BOOKS_SPEC = [
    # --- STANDARD 6 ---
    {"standard": 6, "subject": "Science", "medium": "English", "term": "Term 1", "title": "Class 6 Science (English Medium) Term 1", "rel_path": "sources/textbooks/standard_06/science/english/std06_sci_t1_en.pdf"},
    {"standard": 6, "subject": "Science", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 6 அறிவியல் (தமிழ் வழி) பருவம் 1", "rel_path": "sources/textbooks/standard_06/science/tamil/std06_sci_t1_ta.pdf"},
    {"standard": 6, "subject": "Social Science", "medium": "English", "term": "Term 1", "title": "Class 6 Social Science (English Medium) Term 1", "rel_path": "sources/textbooks/standard_06/social_science/english/std06_soc_t1_en.pdf"},
    {"standard": 6, "subject": "Social Science", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 6 சமூக அறிவியல் (தமிழ் வழி) பருவம் 1", "rel_path": "sources/textbooks/standard_06/social_science/tamil/std06_soc_t1_ta.pdf"},
    {"standard": 6, "subject": "Mathematics", "medium": "English", "term": "Term 1", "title": "Class 6 Mathematics (English Medium) Term 1", "rel_path": "sources/textbooks/standard_06/mathematics/english/std06_mat_t1_en.pdf"},
    {"standard": 6, "subject": "Mathematics", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 6 கணிதம் (தமிழ் வழி) பருவம் 1", "rel_path": "sources/textbooks/standard_06/mathematics/tamil/std06_mat_t1_ta.pdf"},
    {"standard": 6, "subject": "Tamil", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 6 தமிழ் பருவம் 1", "rel_path": "sources/textbooks/standard_06/tamil/std06_tam_t1.pdf"},
    {"standard": 6, "subject": "English", "medium": "English", "term": "Term 1", "title": "Class 6 English Term 1", "rel_path": "sources/textbooks/standard_06/english/std06_eng_t1.pdf"},

    # --- STANDARD 7 ---
    {"standard": 7, "subject": "Science", "medium": "English", "term": "Term 1", "title": "Class 7 Science (English Medium) Term 1", "rel_path": "sources/textbooks/standard_07/science/english/std07_sci_t1_en.pdf"},
    {"standard": 7, "subject": "Science", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 7 அறிவியல் (தமிழ் வழி) பருவம் 1", "rel_path": "sources/textbooks/standard_07/science/tamil/std07_sci_t1_ta.pdf"},
    {"standard": 7, "subject": "Social Science", "medium": "English", "term": "Term 1", "title": "Class 7 Social Science (English Medium) Term 1", "rel_path": "sources/textbooks/standard_07/social_science/english/std07_soc_t1_en.pdf"},
    {"standard": 7, "subject": "Social Science", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 7 சமூக அறிவியல் (தமிழ் வழி) பருவம் 1", "rel_path": "sources/textbooks/standard_07/social_science/tamil/std07_soc_t1_ta.pdf"},
    {"standard": 7, "subject": "Mathematics", "medium": "English", "term": "Term 1", "title": "Class 7 Mathematics (English Medium) Term 1", "rel_path": "sources/textbooks/standard_07/mathematics/english/std07_mat_t1_en.pdf"},
    {"standard": 7, "subject": "Mathematics", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 7 கணிதம் (தமிழ் வழி) பருவம் 1", "rel_path": "sources/textbooks/standard_07/mathematics/tamil/std07_mat_t1_ta.pdf"},
    {"standard": 7, "subject": "Tamil", "medium": "Tamil", "term": "Term 1", "title": "வகுப்பு 7 தமிழ் பருவம் 1", "rel_path": "sources/textbooks/standard_07/tamil/std07_tam_t1.pdf"},
    {"standard": 7, "subject": "English", "medium": "English", "term": "Term 1", "title": "Class 7 English Term 1", "rel_path": "sources/textbooks/standard_07/english/std07_eng_t1.pdf"},

    # --- STANDARD 8 ---
    {"standard": 8, "subject": "Science", "medium": "English", "term": "Annual", "title": "Class 8 Science (English Medium)", "rel_path": "sources/textbooks/standard_08/science/english/std08_sci_en.pdf"},
    {"standard": 8, "subject": "Science", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 8 அறிவியல் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_08/science/tamil/std08_sci_ta.pdf"},
    {"standard": 8, "subject": "Social Science", "medium": "English", "term": "Annual", "title": "Class 8 Social Science (English Medium)", "rel_path": "sources/textbooks/standard_08/social_science/english/std08_soc_en.pdf"},
    {"standard": 8, "subject": "Social Science", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 8 சமூக அறிவியல் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_08/social_science/tamil/std08_soc_ta.pdf"},
    {"standard": 8, "subject": "Mathematics", "medium": "English", "term": "Annual", "title": "Class 8 Mathematics (English Medium)", "rel_path": "sources/textbooks/standard_08/mathematics/english/std08_mat_en.pdf"},
    {"standard": 8, "subject": "Mathematics", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 8 கணிதம் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_08/mathematics/tamil/std08_mat_ta.pdf"},
    {"standard": 8, "subject": "Tamil", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 8 தமிழ்", "rel_path": "sources/textbooks/standard_08/tamil/std08_tam.pdf"},
    {"standard": 8, "subject": "English", "medium": "English", "term": "Annual", "title": "Class 8 English", "rel_path": "sources/textbooks/standard_08/english/std08_eng.pdf"},

    # --- STANDARD 9 ---
    {"standard": 9, "subject": "Science", "medium": "English", "term": "Annual", "title": "Class 9 Science (English Medium)", "rel_path": "sources/textbooks/standard_09/science/english/std09_sci_en.pdf"},
    {"standard": 9, "subject": "Science", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 9 அறிவியல் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_09/science/tamil/std09_sci_ta.pdf"},
    {"standard": 9, "subject": "Social Science", "medium": "English", "term": "Annual", "title": "Class 9 Social Science (English Medium)", "rel_path": "sources/textbooks/standard_09/social_science/english/std09_soc_en.pdf"},
    {"standard": 9, "subject": "Social Science", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 9 சமூக அறிவியல் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_09/social_science/tamil/std09_soc_ta.pdf"},
    {"standard": 9, "subject": "Mathematics", "medium": "English", "term": "Annual", "title": "Class 9 Mathematics (English Medium)", "rel_path": "sources/textbooks/standard_09/mathematics/english/std09_mat_en.pdf"},
    {"standard": 9, "subject": "Mathematics", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 9 கணிதம் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_09/mathematics/tamil/std09_mat_ta.pdf"},
    {"standard": 9, "subject": "Tamil", "medium": "Tamil", "term": "Annual", "title": "வகுப்பு 9 தமிழ்", "rel_path": "sources/textbooks/standard_09/tamil/std09_tam.pdf"},
    {"standard": 9, "subject": "English", "medium": "English", "term": "Annual", "title": "Class 9 English", "rel_path": "sources/textbooks/standard_09/english/std09_eng.pdf"},

    # --- STANDARD 10 ---
    {"standard": 10, "subject": "Science", "medium": "English", "term": "Annual", "title": "Class 10 Science (English Medium)", "rel_path": "sources/textbooks/standard_10/science/english/std10_science_em_official.html"},
    {"standard": 10, "subject": "Science", "medium": "Tamil", "term": "Annual", "title": "பத்தாம் வகுப்பு அறிவியல் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_10/science/tamil/std10_science_tm_official.html"},
    {"standard": 10, "subject": "Social Science", "medium": "English", "term": "Annual", "title": "Class 10 Social Science (English Medium)", "rel_path": "sources/textbooks/standard_10/social_science/english/std10_soc_en.html"},
    {"standard": 10, "subject": "Social Science", "medium": "Tamil", "term": "Annual", "title": "பத்தாம் வகுப்பு சமூக அறிவியல் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_10/social_science/tamil/std10_soc_ta.html"},
    {"standard": 10, "subject": "Mathematics", "medium": "English", "term": "Annual", "title": "Class 10 Mathematics (English Medium)", "rel_path": "sources/textbooks/standard_10/mathematics/english/std10_mat_en.pdf"},
    {"standard": 10, "subject": "Mathematics", "medium": "Tamil", "term": "Annual", "title": "பத்தாம் வகுப்பு கணிதம் (தமிழ் வழி)", "rel_path": "sources/textbooks/standard_10/mathematics/tamil/std10_mat_ta.pdf"},
    {"standard": 10, "subject": "Tamil", "medium": "Tamil", "term": "Annual", "title": "பத்தாம் வகுப்பு தமிழ்", "rel_path": "sources/textbooks/standard_10/tamil/std10_tam.pdf"},
    {"standard": 10, "subject": "English", "medium": "English", "term": "Annual", "title": "Class 10 English", "rel_path": "sources/textbooks/standard_10/english/std10_eng.pdf"}
]

def update_tracker_table():
    """Generates the master tracker CSV with all books across Standards 6 to 10."""
    rows = []
    for item in MASTER_BOOKS_SPEC:
        std = item["standard"]
        subj = item["subject"]
        med = item["medium"]
        code = f"SRC_TB_STD{std:02d}_{subj[:3].upper()}_{med[:2].upper()}"
        full_path = os.path.join(BASE_DIR, "aspirant-data", item["rel_path"])
        
        status = "Collected" if os.path.exists(full_path) else "Pending"
        checksum = ""
        if os.path.exists(full_path):
            with open(full_path, "rb") as f:
                checksum = hashlib.sha256(f.read()).hexdigest()

        rows.append({
            "source_id": code,
            "standard": str(std),
            "subject": subj,
            "medium": med,
            "term": item["term"],
            "academic_year": "2024-2025",
            "edition": "Samacheer Kalvi Edition",
            "title": item["title"],
            "pdf_filename": item["rel_path"],
            "source_url": "https://textbookcorp.in / https://tnschools.gov.in",
            "checksum_sha256": checksum,
            "page_count": "",
            "collection_status": status,
            "extraction_status": "Pending",
            "review_status": "Pending",
            "import_status": "Pending",
            "download_date": "2026-11-07" if status == "Collected" else ""
        })

    fieldnames = list(rows[0].keys())
    with open(TRACKER_CSV, "w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(rows)

    print(f"Master tracker CSV updated with {len(rows)} books across Standards 6 to 10.")
    return rows

if __name__ == "__main__":
    update_tracker_table()

