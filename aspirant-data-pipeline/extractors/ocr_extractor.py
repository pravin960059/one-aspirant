"""
OCR Extractor Module
Uses RapidOCR (ONNX Runtime) with PyMuPDF rendering for high-accuracy bilingual text extraction
from scanned TNPSC question papers and answer keys.
"""

import os
import io
import fitz
from typing import Dict, Any, List, Optional
from rapidocr_onnxruntime import RapidOCR

class OCRExtractor:
    def __init__(self, dpi: int = 200, output_dir: str = "aspirant-data/extracted"):
        self.dpi = dpi
        self.output_dir = output_dir
        os.makedirs(self.output_dir, exist_ok=True)
        self.engine = RapidOCR()

    def ocr_pdf_page(self, pdf_path: str, page_number: int) -> Dict[str, Any]:
        """
        Renders a single PDF page and extracts text lines and bounding boxes using RapidOCR.
        page_number is 1-indexed.
        """
        if not os.path.exists(pdf_path):
            raise FileNotFoundError(f"PDF not found: {pdf_path}")

        doc = fitz.open(pdf_path)
        if page_number < 1 or page_number > len(doc):
            doc.close()
            raise ValueError(f"Page number {page_number} out of range (1..{len(doc)})")

        page = doc[page_number - 1]
        
        # Check if page already has digital text (e.g. digital textbooks)
        native_text = page.get_text("text").strip()
        if len(native_text) > 200:
            doc.close()
            return {
                "page_number": page_number,
                "text": native_text,
                "is_ocr": False,
                "confidence": 1.0,
                "boxes": []
            }

        # For scanned PDFs, render high-res image
        mat = fitz.Matrix(self.dpi / 72.0, self.dpi / 72.0)
        pix = page.get_pixmap(matrix=mat)
        img_bytes = pix.tobytes("png")
        doc.close()

        # Run OCR
        ocr_result, elapse = self.engine(img_bytes)
        
        lines = []
        confs = []
        boxes = []

        if ocr_result:
            for item in ocr_result:
                # item: [polygon_points, text, confidence]
                poly, txt, conf = item
                lines.append(txt)
                confs.append(float(conf))
                boxes.append({
                    "text": txt,
                    "confidence": round(float(conf), 3),
                    "box": poly
                })

        full_text = "\n".join(lines)
        avg_conf = (sum(confs) / len(confs)) if confs else 0.0

        return {
            "page_number": page_number,
            "text": full_text,
            "is_ocr": True,
            "confidence": round(avg_conf, 3),
            "boxes": boxes
        }

    def ocr_pdf_range(self, pdf_path: str, start_page: int, end_page: int) -> List[Dict[str, Any]]:
        """Extracts text across a range of pages in a scanned PDF."""
        results = []
        for p in range(start_page, end_page + 1):
            res = self.ocr_pdf_page(pdf_path, p)
            results.append(res)
        return results
