import re
import unicodedata
from typing import Tuple, Optional

# Unicode range for Tamil
TAMIL_UNICODE_RE = re.compile(r'[\u0B80-\u0BFF]')

# Common headers / footers patterns in Tamil Nadu textbooks
HEADER_FOOTER_PATTERNS = [
    re.compile(r'^\s*\d+\s*\|\s*P\s*a\s*g\s*e', re.IGNORECASE | re.MULTILINE),
    re.compile(r'^\s*Standard\s+\d+\s+.*?(Science|Social Science|Mathematics)', re.IGNORECASE | re.MULTILINE),
    re.compile(r'^\s*Tamil\s+Nadu\s+Textbook\s+Corporation', re.IGNORECASE | re.MULTILINE),
    re.compile(r'^\s*www\.tntextbooks\.in', re.IGNORECASE | re.MULTILINE),
    re.compile(r'^\s*Page\s+\d+\s*$', re.IGNORECASE | re.MULTILINE)
]

class TextCleaner:
    """
    Cleans raw text extracted from textbooks and exam papers.
    Handles Unicode normalization, Tamil script detection, whitespace cleanup, and header/footer stripping.
    """

    @staticmethod
    def normalize_text(text: str) -> str:
        """Applies Unicode NFC normalization and strips invisible null/control characters."""
        if not text:
            return ""
        # NFC Unicode normalization
        normalized = unicodedata.normalize("NFC", text)
        # Remove null and non-printable control chars except newlines and tabs
        normalized = "".join(ch for ch in normalized if ch == '\n' or ch == '\t' or unicodedata.category(ch)[0] != 'C')
        return normalized

    @staticmethod
    def remove_headers_and_footers(text: str) -> str:
        """Removes repeated running page headers, footers, and copyright URLs."""
        cleaned = text
        for pat in HEADER_FOOTER_PATTERNS:
            cleaned = pat.sub('', cleaned)
        # Collapse excessive newlines
        cleaned = re.sub(r'\n{3,}', '\n\n', cleaned)
        return cleaned.strip()

    @staticmethod
    def is_tamil_unicode(text: str) -> bool:
        """Returns True if the text contains Tamil Unicode characters."""
        return bool(TAMIL_UNICODE_RE.search(text))

    @staticmethod
    def detect_encoding_anomaly(text: str) -> bool:
        """
        Detects if text appears to be using legacy Tamil fonts (like Bamini / Shree-Lipi / Vanavil)
        which render as ASCII or Latin characters without standard Tamil Unicode codepoints.
        """
        # If text has high density of uncommon punctuation combos (e.g., k^, ,g; etc.)
        legacy_tokens = [",g;", "k^", "jpd;", "vd;", "fs;"]
        match_count = sum(1 for token in legacy_tokens if token in text)
        return match_count >= 3

