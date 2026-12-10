import os
import json
import fitz
from google import genai
from google.genai import types

env_path = ".env"
api_key = None
with open(env_path, "r", encoding="utf-8") as f:
    for line in f:
        if line.startswith("GEMINI_API_KEY="):
            api_key = line.strip().split("=", 1)[1].strip()

client = genai.Client(api_key=api_key)
doc = fitz.open("aspirant-data/sources/tnpsc/group_2/tnpsc_g2_2024_prelims_final_key.pdf")

all_keys = {}
for p_idx, page in enumerate(doc):
    pix = page.get_pixmap(dpi=200)
    prompt = (
        "Extract all question numbers and answer keys from this official TNPSC final key table page into a JSON object:\n"
        '{"1": "A", "2": "B", ...}.\n'
        'Some answers may be multiple like "A/C" or "*". Include them as given.\n'
        "Return ONLY valid JSON."
    )
    # Robust retry across model priorities
    models = ["gemini-2.5-flash-lite", "gemini-3.5-flash", "gemini-2.5-flash"]
    keys = {}
    for attempt, model_name in enumerate(models, 1):
        try:
            res = client.models.generate_content(
                model=model_name,
                contents=[types.Part.from_bytes(data=pix.tobytes("jpeg"), mime_type="image/jpeg"), prompt],
                config=types.GenerateContentConfig(response_mime_type="application/json")
            )
            keys = json.loads(res.text)
            print(f"Page {p_idx+1} keys extracted with {model_name}: {len(keys)}")
            break
        except Exception as e:
            print(f"Attempt {attempt} with {model_name} failed: {e}. Retrying with next model...")
            import time
            time.sleep(3)
    all_keys.update(keys)

print("Total G2 2024 keys:", len(all_keys))
nums = sorted([int(k) for k in all_keys.keys()])
print("Min Q:", min(nums) if nums else None, "| Max Q:", max(nums) if nums else None)

out_path = "aspirant-data/extracted/tnpsc_g2_2024_parsed_keys.json"
os.makedirs(os.path.dirname(out_path), exist_ok=True)
with open(out_path, "w", encoding="utf-8") as f:
    json.dump(all_keys, f, indent=2)
print("Saved to", out_path)
