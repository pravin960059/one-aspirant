import os
import json
from typing import Dict, Any, Optional, List

class OCRExtractor:
    """
    Handles OCR for scanned educational PDFs and question papers.
    Supports bilingual Tamil and English text extraction with layout and image preprocessing.
    """

    def __init__(self, languages: str = "eng+tam", dpi: int = 300, output_dir: str = "aspirant-data/extracted"):
        self.languages = languages
        self.dpi = dpi
        self.output_dir = output_dir
        os.makedirs(self.output_dir, exist_ok=True)

    def preprocess_image(self, image_bytes: bytes) -> bytes:
        """
        Applies image preprocessing: contrast adjustment, grayscale conversion, and noise filtering.
        Uses Pillow / OpenCV where available.
        """
        try:
            from PIL import Image, ImageEnhance, ImageFilter
            import io
            img = Image.open(io.BytesIO(image_bytes)).convert("L")  # Convert to grayscale
            # Enhance contrast
            enhancer = ImageEnhance.Contrast(img)
            img = enhancer.enhance(1.8)
            # Gentle median filter for salt-and-pepper noise reduction
            img = img.filter(ImageFilter.MedianFilter(size=3))
            output_io = io.BytesIO()
            img.save(output_io, format="PNG")
            return output_io.getvalue()
        except Exception as e:
            print(f"[OCRExtractor] Image preprocessing fallback ({e})")
            return image_bytes

    def ocr_pdf_page(self, pdf_path: str, page_number: int) -> Dict[str, Any]:
        """
        Renders a single PDF page at 300 DPI and performs OCR using PyMuPDF or Tesseract.
        """
        try:
            import fitz
        except ImportError:
            raise ImportError("PyMuPDF is required for rendering pages. Install via pip install pymupdf")

        if not os.path.exists(pdf_path):
            raise FileNotFoundError(f"PDF not found: {pdf_path}")

        doc = fitz.open(pdf_path)
        if page_number < 1 or page_number > len(doc):
            doc.close()
            raise ValueError(f"Page number {page_number} out of range (1..{len(doc)})")

        page = doc[page_number - 1]
        
        # Check if page already has native digital text
        native_text = page.get_text("text").strip()
        if len(native_text) > 100:
            doc.close()
            return {
                "page_number": page_number,
                "text": native_text,
                "is_ocr": False,
                "confidence": 1.0
            }

        # Otherwise, render page image at high DPI for OCR
        zoom = self.dpi / 72.0
        mat = fitz.Matrix(zoom, zoom)
        pix = page.get_pixmap(matrix=mat)
        img_bytes = pix.tobytes("png")
        doc.close()

        # Run OCR
        ocr_text = ""
        confidence = 0.0

        try:
            import pytesseract
            from PIL import Image
            import io
            preprocessed_bytes = self.preprocess_image(img_bytes)
            pil_img = Image.open(io.BytesIO(preprocessed_bytes))
            
            # Run Tesseract with bilingual languages
            ocr_text = pytesseract.image_to_string(pil_img, lang=self.languages)
            
            # Confidence estimation
            data = pytesseract.image_to_data(pil_img, lang=self.languages, output_type=pytesseract.Output.DICT)
            confs = [int(c) for c in data['conf'] if str(c).isdigit() and int(c) >= 0]
            confidence = (sum(confs) / len(confs)) / 100.0 if confs else 0.5
        except Exception as e:
            # Fallback if tesseract binary is not installed locally
            ocr_text = native_text
            confidence = 0.6
            print(f"[OCRExtractor] Note: Tesseract local runner not available ({e}). Using native PDF stream.")

        return {
            "page_number": page_number,
            "text": ocr_text,
            "is_ocr": True,
            "confidence": round(confidence, 2)
        }

