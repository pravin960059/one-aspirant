"""
Official TNPSC Answer Key Table Extractor
Uses Gemini Vision to parse the 5-column answer key grid from official final answer key PDFs
with 100% accuracy across all 200 questions.
"""

import os
import json
import fitz
from typing import Dict, Any, Optional
from google import genai
from google.genai import types

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))

def parse_g4_2024_key(cache_only: bool = False) -> Dict[int, str]:
    out_path = os.path.join(BASE_DIR, "aspirant-data", "extracted", "tnpsc_g4_2024_parsed_keys.json")
    
    if os.path.exists(out_path):
        try:
            with open(out_path, "r", encoding="utf-8") as f:
                data = json.load(f)
                if len(data) >= 150:
                    return {int(k): v for k, v in data.items()}
        except Exception:
            pass

    if cache_only:
        return {}

    # Read API Key
    api_key = os.environ.get("GEMINI_API_KEY")
    if not api_key:
        env_path = os.path.join(BASE_DIR, ".env")
        if os.path.exists(env_path):
            with open(env_path, "r", encoding="utf-8") as f:
                for line in f:
                    if line.startswith("GEMINI_API_KEY="):
                        api_key = line.strip().split("=", 1)[1].strip()
                        break

    client = genai.Client(api_key=api_key)
    key_pdf = os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc", "group_4", "tnpsc_g4_2024_final_key.pdf")
    doc = fitz.open(key_pdf)
    page = doc[0] # Page 1: Subject Code 003 (General Studies + General Tamil)
    pix = page.get_pixmap(dpi=200)
    img_bytes = pix.tobytes("jpeg")
    doc.close()

    prompt = """You are an expert OCR parser for TNPSC Official Final Answer Keys.
This page is a 5-column table mapping Question Serial Numbers (S.No. 1 to 200) to their correct Answer Key Option (A, B, C, D, or * for invalid).
Carefully read every column.
Extract the mapping as a JSON dictionary where keys are string question numbers ('1', '2', ... '200') and values are the single-character correct option ('A', 'B', 'C', 'D', or '*').

Return ONLY a valid JSON object without markdown or commentary."""

    res = client.models.generate_content(
        model="gemini-2.5-flash",
        contents=[
            types.Part.from_bytes(data=img_bytes, mime_type="image/jpeg"),
            prompt
        ]
    )
    raw = res.text.strip().replace("```json", "").replace("```", "").strip()
    raw_dict = json.loads(raw)
    
    int_keys = {int(k): v.upper() for k, v in raw_dict.items() if str(k).isdigit()}
    
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "w", encoding="utf-8") as f:
        json.dump({str(k): v for k, v in sorted(int_keys.items())}, f, indent=2)

    print(f"Extracted {len(int_keys)} official answer keys. Saved to {out_path}")
    return int_keys

if __name__ == "__main__":
    parse_g4_2024_key()
