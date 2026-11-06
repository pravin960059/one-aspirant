import os
import sys
import hashlib
import requests
import fitz

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TRACKER_CSV = os.path.join(BASE_DIR, "aspirant-data", "tracker", "textbooks_tracker.csv")

CORE_TEXTBOOKS = [
    {
        "source_id": "SRC_TB_STD08_SCI_TA",
        "standard": 8,
        "subject": "Science",
        "medium": "Tamil",
        "title": "வகுப்பு 8 அறிவியல் (தமிழ் வழி)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Science_Tamil%20Medium_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/science/tamil/std08_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_MAT_TA",
        "standard": 8,
        "subject": "Mathematics",
        "medium": "Tamil",
        "title": "வகுப்பு 8 கணிதம் (தமிழ் வழி)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Maths_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/mathematics/tamil/std08_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD08_SOC_TA",
        "standard": 8,
        "subject": "Social Science",
        "medium": "Tamil",
        "title": "வகுப்பு 8 சமூக அறிவியல் (தமிழ் வழி)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/8th_Social%20Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_08/social_science/tamil/std08_soc_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_SCI_TA",
        "standard": 9,
        "subject": "Science",
        "medium": "Tamil",
        "title": "வகுப்பு 9 அறிவியல் (தமிழ் வழி)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/science/tamil/std09_sci_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_MAT_TA",
        "standard": 9,
        "subject": "Mathematics",
        "medium": "Tamil",
        "title": "வகுப்பு 9 கணிதம் (தமிழ் வழி)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Maths_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/mathematics/tamil/std09_mat_ta.pdf"
    },
    {
        "source_id": "SRC_TB_STD09_SOC_TA",
        "standard": 9,
        "subject": "Social Science",
        "medium": "Tamil",
        "title": "வகுப்பு 9 சமூக அறிவியல் (தமிழ் வழி)",
        "url": "https://d1e5r329t7a85t.cloudfront.net/syllabuspdf/9th_Social%20Science_TM_Text.pdf",
        "dest": "aspirant-data/sources/textbooks/standard_09/social_science/tamil/std09_soc_ta.pdf"
    }
]

def download_and_track():
    print("=" * 80)
    print("📥 DOWNLOADING OFFICIAL SAMACHEER KALVI TEXTBOOKS")
    print("=" * 80)

    for item in CORE_TEXTBOOKS:
        full_dest = os.path.join(BASE_DIR, item["dest"])
        os.makedirs(os.path.dirname(full_dest), exist_ok=True)

        if os.path.exists(full_dest) and os.path.getsize(full_dest) > 1000000:
            print(f"✓ Already collected ({os.path.getsize(full_dest):,} bytes): {item['title']}")
        else:
            print(f"\nDownloading: {item['title']} from {item['url']}...")
            try:
                r = requests.get(item["url"], stream=True, timeout=60)
                if r.status_code == 200:
                    total = 0
                    with open(full_dest, "wb") as f:
                        for chunk in r.iter_content(chunk_size=131072):
                            f.write(chunk)
                            total += len(chunk)
                    print(f"  ✓ Downloaded {total:,} bytes -> {item['dest']}")
                else:
                    print(f"  ✕ HTTP {r.status_code} for {item['url']}")
                    continue
            except Exception as e:
                print(f"  ✕ Failed to download {item['title']}: {e}")
                continue

        # Verify with PyMuPDF
        try:
            doc = fitz.open(full_dest)
            pages = len(doc)
            doc.close()
            print(f"  ✓ Integrity verified: {pages} pages in PDF.")
        except Exception as e:
            print(f"  ✕ PDF verification error: {e}")

if __name__ == "__main__":
    download_and_track()

