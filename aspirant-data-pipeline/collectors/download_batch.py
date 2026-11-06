import os
import sys
import hashlib
import requests
from typing import Dict, Any

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
TRACKER_CSV = os.path.join(BASE_DIR, "aspirant-data", "tracker", "textbooks_tracker.csv")

# Direct CloudFront and State Board repository URLs for fast reliable downloads
DIRECT_RESOURCES = [
    # Standard 10
    {
        "source_id": "SRC_TB_STD10_SCI_EN",
        "url": "https://d1wpyxz35bzzz4.cloudfront.net/tnschools/10-Science-EM/10-Science-EM.html",
        "dest": "aspirant-data/sources/textbooks/standard_10/science/english/std10_science_em_official.html"
    },
    {
        "source_id": "SRC_TB_STD10_SCI_TA",
        "url": "https://d1wpyxz35bzzz4.cloudfront.net/tnschools/10-Science-TM/10-Science-TM.html",
        "dest": "aspirant-data/sources/textbooks/standard_10/science/tamil/std10_science_tm_official.html"
    },
    {
        "source_id": "SRC_TB_STD10_SOC_EN",
        "url": "https://d1wpyxz35bzzz4.cloudfront.net/tnschools/10-SOCIALSCIENCE-EM/10-SOCIALSCIENCE-EM.html",
        "dest": "aspirant-data/sources/textbooks/standard_10/social_science/english/std10_soc_en.html"
    },
    {
        "source_id": "SRC_TB_STD10_SOC_TA",
        "url": "https://d1wpyxz35bzzz4.cloudfront.net/tnschools/10-SOCIALSCIENCE-TM/10-SOCIALSCIENCE-TM.html",
        "dest": "aspirant-data/sources/textbooks/standard_10/social_science/tamil/std10_soc_ta.html"
    }
]

def download_file(url: str, dest_rel_path: str) -> bool:
    full_path = os.path.join(BASE_DIR, dest_rel_path)
    os.makedirs(os.path.dirname(full_path), exist_ok=True)

    if os.path.exists(full_path) and os.path.getsize(full_path) > 10000:
        print(f"Already exists ({os.path.getsize(full_path):,} bytes): {dest_rel_path}")
        return True

    print(f"Downloading from {url} -> {dest_rel_path}...")
    try:
        r = requests.get(url, timeout=30, stream=True)
        if r.status_code == 200:
            with open(full_path, "wb") as f:
                for chunk in r.iter_content(chunk_size=65536):
                    f.write(chunk)
            print(f"Successfully saved {dest_rel_path} ({os.path.getsize(full_path):,} bytes)")
            return True
        else:
            print(f"HTTP Error {r.status_code} for {url}")
            return False
    except Exception as e:
        print(f"Error downloading {url}: {e}")
        return False

def run_download_batch():
    print("=" * 80)
    print("📥 Starting Textbook Batch Downloader for Standards 6 to 10")
    print("=" * 80)

    for item in DIRECT_RESOURCES:
        download_file(item["url"], item["dest"])

if __name__ == "__main__":
    run_download_batch()

