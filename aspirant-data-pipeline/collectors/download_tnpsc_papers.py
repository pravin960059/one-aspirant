"""
TNPSC Previous Question Papers & Answer Keys Collector
Downloads official bilingual Question Papers and Final Answer Keys directly from tnpsc.gov.in
Verifies file integrity with PyMuPDF and updates tnpsc_papers_tracker.csv with SHA-256 checksums.
"""

import os
import sys
import csv
import hashlib
import requests
import fitz
import urllib3

urllib3.disable_warnings()

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TRACKER_CSV = os.path.join(BASE_DIR, "aspirant-data", "tracker", "tnpsc_papers_tracker.csv")

TNPSC_PAPERS = [
    # Group 4 - 2024
    {
        "source_id": "SRC_TNPSC_G4_2024_GS",
        "exam_group": "Group 4",
        "exam_name": "Combined Civil Services Examination IV (2024)",
        "exam_year": 2024,
        "exam_date": "2024-06-09",
        "paper_name": "General Studies & Tamil Eligibility Test (Subject Code 003)",
        "language": "Bilingual",
        "question_count": 200,
        "qp_url": "https://www.tnpsc.gov.in/Tentative/Document/01_2024_GR_IV_GENERAL_TAMIL.pdf",
        "qp_dest": "aspirant-data/sources/tnpsc/group_4/tnpsc_g4_2024_question_paper.pdf",
        "key_url": "https://www.tnpsc.gov.in/Document/Answerkeyfinalresult/01_2024_Final%20_Answer_Key_GT_GE.pdf",
        "key_dest": "aspirant-data/sources/tnpsc/group_4/tnpsc_g4_2024_final_key.pdf"
    },
    # Group 4 - 2022
    {
        "source_id": "SRC_TNPSC_G4_2022_REAL",
        "exam_group": "Group 4",
        "exam_name": "Combined Civil Services Examination IV (2022)",
        "exam_year": 2022,
        "exam_date": "2022-07-24",
        "paper_name": "General Studies & Tamil Eligibility Test (Subject Code 003)",
        "language": "Bilingual",
        "question_count": 200,
        "qp_url": "https://www.tnpsc.gov.in/Tentative/Document/CCS4T_2022_OPT.pdf",
        "qp_dest": "aspirant-data/sources/tnpsc/group_4/tnpsc_g4_2022_question_paper.pdf",
        "key_url": "https://www.tnpsc.gov.in/Document/Answerkeyfinalresult/07_22_GR_IV_FINAL_KEY.pdf",
        "key_dest": "aspirant-data/sources/tnpsc/group_4/tnpsc_g4_2022_final_key.pdf"
    },
    # Group 1 - 2024
    {
        "source_id": "SRC_TNPSC_G1_2024_PRE",
        "exam_group": "Group 1",
        "exam_name": "Combined Civil Services Examination I (Prelims 2024)",
        "exam_year": 2024,
        "exam_date": "2024-07-13",
        "paper_name": "General Studies with Aptitude and Mental Ability (Subject Code 003)",
        "language": "Bilingual",
        "question_count": 200,
        "qp_url": "https://www.tnpsc.gov.in/Tentative/Document/04_2024_CCSE_P_I_13_07_24.pdf",
        "qp_dest": "aspirant-data/sources/tnpsc/group_1/tnpsc_g1_2024_prelims_question_paper.pdf",
        "key_url": "https://www.tnpsc.gov.in/Document/Answerkeyfinalresult/04_2024_GR_I_PRELIM_FAK.pdf",
        "key_dest": "aspirant-data/sources/tnpsc/group_1/tnpsc_g1_2024_prelims_final_key.pdf"
    },
    # Group 1 - 2022
    {
        "source_id": "SRC_TNPSC_G1_2022_PRE",
        "exam_group": "Group 1",
        "exam_name": "Combined Civil Services Examination I (Prelims 2022)",
        "exam_year": 2022,
        "exam_date": "2022-11-19",
        "paper_name": "General Studies (Degree Standard) (Subject Code 003)",
        "language": "Bilingual",
        "question_count": 200,
        "qp_url": "https://www.tnpsc.gov.in/Tentative/Document/2022_16_CCS1P_2022_TENTATIVE_ANSKEY.pdf",
        "qp_dest": "aspirant-data/sources/tnpsc/group_1/tnpsc_g1_2022_prelims_question_paper.pdf",
        "key_url": "https://www.tnpsc.gov.in/Document/Answerkeyfinalresult/Gr_I_Ans_Key_19_11_22.pdf",
        "key_dest": "aspirant-data/sources/tnpsc/group_1/tnpsc_g1_2022_prelims_final_key.pdf"
    },
    # Group 2 / 2A - 2024
    {
        "source_id": "SRC_TNPSC_G2_2024_PRE",
        "exam_group": "Group 2",
        "exam_name": "Combined Civil Services Examination II / IIA (Prelims 2024)",
        "exam_year": 2024,
        "exam_date": "2024-09-14",
        "paper_name": "General Studies with General Tamil (Subject Code 001)",
        "language": "Bilingual",
        "question_count": 200,
        "qp_url": "https://www.tnpsc.gov.in/Tentative/Document/08_2024_CCSEII_IIA_GS_GT.pdf",
        "qp_dest": "aspirant-data/sources/tnpsc/group_2/tnpsc_g2_2024_prelims_question_paper.pdf",
        "key_url": "https://www.tnpsc.gov.in/Document/Answerkeyfinalresult/08_2024_PE_14092024_FAK.pdf",
        "key_dest": "aspirant-data/sources/tnpsc/group_2/tnpsc_g2_2024_prelims_final_key.pdf"
    },
    # Group 2 / 2A - 2022
    {
        "source_id": "SRC_TNPSC_G2_2022_PRE",
        "exam_group": "Group 2",
        "exam_name": "Combined Civil Services Examination II / IIA (Prelims 2022)",
        "exam_year": 2022,
        "exam_date": "2022-05-21",
        "paper_name": "General Studies (Subject Code 003)",
        "language": "Bilingual",
        "question_count": 200,
        "qp_url": "https://www.tnpsc.gov.in/Tentative/Document/General%20Studies%20-%20CCS2E%20-%202022%20-%20Answer%20Key_opt.pdf",
        "qp_dest": "aspirant-data/sources/tnpsc/group_2/tnpsc_g2_2022_prelims_question_paper.pdf",
        "key_url": "https://www.tnpsc.gov.in/Document/Answerkeyfinalresult/GROUP_II_032022_PRELIMS_FIN_KEY.pdf",
        "key_dest": "aspirant-data/sources/tnpsc/group_2/tnpsc_g2_2022_prelims_final_key.pdf"
    }
]

def compute_sha256(filepath):
    hasher = hashlib.sha256()
    with open(filepath, "rb") as f:
        while chunk := f.read(65536):
            hasher.update(chunk)
    return hasher.hexdigest()

def download_file(url, dest_path, desc):
    full_path = os.path.join(BASE_DIR, dest_path)
    os.makedirs(os.path.dirname(full_path), exist_ok=True)

    # Check if already downloaded and valid
    if os.path.exists(full_path) and os.path.getsize(full_path) > 10000:
        try:
            doc = fitz.open(full_path)
            pages = len(doc)
            doc.close()
            if pages > 0:
                print(f"  ✓ Already downloaded: {desc} ({os.path.getsize(full_path):,} bytes, {pages} pgs)")
                return True
        except Exception:
            pass

    headers = {
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
        "Referer": "https://www.tnpsc.gov.in/english/answerkeys.aspx"
    }
    print(f"  Downloading {desc} from {url}...")
    try:
        r = requests.get(url, headers=headers, stream=True, timeout=30, verify=False)
        if r.status_code == 200:
            total = 0
            with open(full_path, "wb") as f:
                for chunk in r.iter_content(chunk_size=65536):
                    if chunk:
                        f.write(chunk)
                        total += len(chunk)
            # Verify with PyMuPDF
            doc = fitz.open(full_path)
            pages = len(doc)
            doc.close()
            print(f"  ✓ Saved {total:,} bytes ({pages} pages)")
            return True
        else:
            print(f"  ✕ HTTP error {r.status_code} for {url}")
            return False
    except Exception as e:
        print(f"  ✕ Error: {e}")
        return False

def main():
    print("=" * 80)
    print("🏛️ TNPSC OFFICIAL QUESTION PAPERS & ANSWER KEYS COLLECTOR")
    print("=" * 80)

    tracker_rows = []

    for item in TNPSC_PAPERS:
        print(f"\n[{item['exam_group']}] {item['exam_name']}")
        qp_ok = download_file(item["qp_url"], item["qp_dest"], "Question Paper")
        key_ok = download_file(item["key_url"], item["key_dest"], "Final Answer Key")

        full_qp = os.path.join(BASE_DIR, item["qp_dest"])
        checksum = compute_sha256(full_qp) if os.path.exists(full_qp) else ""
        status = "Collected" if (qp_ok and key_ok) else "Failed"

        tracker_rows.append({
            "source_id": item["source_id"],
            "exam_group": item["exam_group"],
            "exam_name": item["exam_name"],
            "exam_year": str(item["exam_year"]),
            "exam_date": item["exam_date"],
            "paper_name": item["paper_name"],
            "language": item["language"],
            "pdf_filename": item["qp_dest"],
            "answer_key_filename": item["key_dest"],
            "question_count": str(item["question_count"]),
            "source_url": item["qp_url"],
            "checksum_sha256": checksum,
            "collection_status": status,
            "extraction_status": "Pending",
            "review_status": "Pending",
            "import_status": "Pending",
            "download_date": "2026-11-07"
        })

    # Save to tracker CSV
    fieldnames = [
        "source_id", "exam_group", "exam_name", "exam_year", "exam_date",
        "paper_name", "language", "pdf_filename", "answer_key_filename",
        "question_count", "source_url", "checksum_sha256", "collection_status",
        "extraction_status", "review_status", "import_status", "download_date"
    ]
    with open(TRACKER_CSV, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        writer.writerows(tracker_rows)

    print("\n" + "=" * 80)
    print(f"📊 Updated tnpsc_papers_tracker.csv with {len(tracker_rows)} official exam papers.")
    print("=" * 80)

if __name__ == "__main__":
    main()

