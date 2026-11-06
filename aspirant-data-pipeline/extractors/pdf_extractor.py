import os
import json
from typing import List, Dict, Any, Optional

class PDFExtractor:
    """
    Layout and text extractor for educational PDFs using PyMuPDF (fitz).
    Classifies documents into:
    - Type 1: Digital PDF (selectable text blocks)
    - Type 2: Scanned PDF (image-heavy, requires OCR)
    - Type 3: Complex layout (multi-column, diagrams, mixed language)
    """

    def __init__(self, output_dir: str = "aspirant-data/extracted"):
        self.output_dir = output_dir
        os.makedirs(self.output_dir, exist_ok=True)

    def inspect_pdf_type(self, pdf_path: str, sample_pages: int = 5) -> Dict[str, Any]:
        """Analyzes a PDF to determine its extraction classification."""
        try:
            import fitz
        except ImportError:
            raise ImportError("PyMuPDF (fitz) is required. Install via pip install pymupdf")

        if not os.path.exists(pdf_path):
            raise FileNotFoundError(f"PDF not found: {pdf_path}")

        doc = fitz.open(pdf_path)
        total_pages = len(doc)
        pages_to_check = min(total_pages, sample_pages)
        
        char_counts = []
        image_counts = []

        for p_idx in range(pages_to_check):
            page = doc[p_idx]
            text = page.get_text("text").strip()
            char_counts.append(len(text))
            image_counts.append(len(page.get_images()))

        doc.close()

        avg_chars = sum(char_counts) / len(char_counts) if char_counts else 0
        total_sample_images = sum(image_counts)

        if avg_chars < 50 and total_sample_images > 0:
            pdf_type = "Type 2: Scanned PDF (Requires OCR)"
            is_scanned = True
        elif total_sample_images >= 3 or avg_chars > 1200:
            pdf_type = "Type 3: Complex Layout (Multi-column / diagrams)"
            is_scanned = False
        else:
            pdf_type = "Type 1: Digital PDF (Standard selectable text)"
            is_scanned = False

        return {
            "pdf_type": pdf_type,
            "total_pages": total_pages,
            "is_scanned": is_scanned,
            "avg_chars_per_page": round(avg_chars, 1),
            "sample_image_count": total_sample_images
        }

    def extract_pages(self, pdf_path: str, source_id: str, max_pages: Optional[int] = None) -> List[Dict[str, Any]]:
        """
        Extracts structured text blocks and page data.
        Saves page-by-page intermediate JSON in aspirant-data/extracted/<source_id>/
        """
        import fitz

        doc = fitz.open(pdf_path)
        extracted_pages = []
        num_pages = min(len(doc), max_pages) if max_pages else len(doc)

        save_dir = os.path.join(self.output_dir, source_id)
        os.makedirs(save_dir, exist_ok=True)

        for p_idx in range(num_pages):
            page = doc[p_idx]
            text = page.get_text("text")
            blocks = page.get_text("blocks")  # (x0, y0, x1, y1, text, block_no, block_type)
            images = page.get_images()

            page_data = {
                "source_id": source_id,
                "page_number": p_idx + 1,
                "raw_text": text,
                "block_count": len(blocks),
                "image_count": len(images),
                "blocks": [
                    {
                        "bbox": [round(b[0], 1), round(b[1], 1), round(b[2], 1), round(b[3], 1)],
                        "text": b[4],
                        "type": b[6]
                    }
                    for b in blocks
                ]
            }

            extracted_pages.append(page_data)

            # Save individual page JSON
            page_file = os.path.join(save_dir, f"page_{p_idx + 1:04d}.json")
            with open(page_file, "w", encoding="utf-8") as f:
                json.dump(page_data, f, ensure_ascii=False, indent=2)

        doc.close()
        print(f"[PDFExtractor] Extracted {len(extracted_pages)} pages for {source_id} to {save_dir}")
        return extracted_pages

