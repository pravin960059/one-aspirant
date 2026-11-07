"""
Gemini Multimodal Vision Question Extractor
Extracts flawless bilingual (Tamil + English) questions and options from scanned TNPSC PDFs,
reconciles them with official final answer keys, and classifies them against the Samacheer syllabus.
Includes automatic 429 rate-limit backoff for Google AI Studio Free Tier (5 RPM).
"""

import os
import re
import json
import time
import fitz
from typing import Dict, List, Any, Optional
from google import genai
from google.genai import types
from google.genai.errors import ClientError

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))

class GeminiVisionExtractor:
    def __init__(self, api_key: Optional[str] = None, model: str = "gemini-2.5-flash"):
        if not api_key:
            env_path = os.path.join(BASE_DIR, ".env")
            if os.path.exists(env_path):
                with open(env_path, "r", encoding="utf-8") as f:
                    for line in f:
                        if line.startswith("GEMINI_API_KEY="):
                            api_key = line.strip().split("=", 1)[1].strip()
                            break
            if not api_key:
                api_key = os.environ.get("GEMINI_API_KEY")

        if not api_key:
            raise ValueError("GEMINI_API_KEY is not set. Please provide it in .env or pass to constructor.")

        self.client = genai.Client(api_key=api_key)
        self.model = model

    def extract_page_questions(self, pdf_path: str, page_number: int, max_retries: int = 3) -> List[Dict[str, Any]]:
        """
        Extracts questions from a single page of a scanned TNPSC PDF.
        page_number is 1-indexed. Handles 429 rate limit with automatic sleep.
        """
        doc = fitz.open(pdf_path)
        if page_number < 1 or page_number > len(doc):
            doc.close()
            return []

        page = doc[page_number - 1]
        pix = page.get_pixmap(dpi=160)
        img_bytes = pix.tobytes("jpeg")
        doc.close()

        prompt = """You are an expert bilingual OCR and document extractor for Tamil Nadu Public Service Commission (TNPSC) examination papers.
Analyze this exam booklet page.
Extract every question appearing on this page into a structured JSON array.
Each question object MUST strictly have the following keys:
- "question_number": integer (e.g. 101, 102)
- "question_ta": Complete question stem in authentic Tamil text
- "question_en": Complete question stem in English text
- "options": JSON object with keys "A", "B", "C", "D", "E". Each key must contain:
    - "text_ta": Tamil option text
    - "text_en": English option text

Important Instructions:
1. Preserve original Tamil and English wording faithfully.
2. For mathematical equations or match-the-following tables, format them clearly in both language versions.
3. If Option E is present (usually "விடை தெரியவில்லை / Answer not known"), include it.
4. Output ONLY a valid JSON array. Do not include markdown codeblocks (```json), explanations, or notes."""

        for attempt in range(max_retries):
            try:
                response = self.client.models.generate_content(
                    model=self.model,
                    contents=[
                        types.Part.from_bytes(data=img_bytes, mime_type="image/jpeg"),
                        prompt
                    ]
                )
                raw = response.text.strip()
                raw = re.sub(r"^```json\s*", "", raw)
                raw = re.sub(r"^```\s*", "", raw)
                raw = re.sub(r"\s*```$", "", raw)

                parsed = json.loads(raw)
                if isinstance(parsed, list):
                    for q in parsed:
                        q["source_page"] = page_number
                    return parsed
                return []
            except ClientError as ce:
                if "429" in str(ce) or "RESOURCE_EXHAUSTED" in str(ce):
                    # Extract suggested retry delay or default to 20 seconds
                    m = re.search(r"retryDelay': '(\d+)s", str(ce))
                    wait_sec = int(m.group(1)) + 2 if m else 20
                    print(f"    ⏳ Rate limit (429) hit. Backing off for {wait_sec}s (Attempt {attempt+1}/{max_retries})...")
                    time.sleep(wait_sec)
                else:
                    print(f"  ✕ Gemini ClientError on page {page_number}: {ce}")
                    return []
            except Exception as e:
                print(f"  ✕ Error extracting page {page_number}: {e}")
                return []
        return []

    def extract_pdf_range(self, pdf_path: str, start_page: int, end_page: int, delay_sec: float = 13.0) -> List[Dict[str, Any]]:
        """Extracts questions across a page range with safe 5 RPM rate-limiting."""
        all_questions = []
        for p in range(start_page, end_page + 1):
            print(f"  Scanning Page {p}/{end_page} with Gemini Vision...")
            qs = self.extract_page_questions(pdf_path, p)
            nums = [q.get("question_number") for q in qs]
            print(f"    ↳ Page {p}: Extracted {len(qs)} questions (Q numbers: {nums})")
            all_questions.extend(qs)
            if p < end_page:
                time.sleep(delay_sec)
        return all_questions
