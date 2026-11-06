import os
import csv
import hashlib
from typing import List, Dict, Any, Optional
from datetime import datetime

class TextbookCollector:
    """
    Manages the collection, checksum verification, and cataloging of Samacheer Kalvi textbooks.
    Tracks standards 6 to 12 across English and Tamil mediums.
    """

    def __init__(self, tracker_csv: str = "aspirant-data/tracker/textbooks_tracker.csv", base_dir: str = "aspirant-data"):
        self.tracker_csv = tracker_csv
        self.base_dir = base_dir

    def calculate_sha256(self, filepath: str) -> str:
        """Computes the SHA-256 checksum of a local file."""
        sha256 = hashlib.sha256()
        with open(filepath, "rb") as f:
            while chunk := f.read(8192):
                sha256.update(chunk)
        return sha256.hexdigest()

    def load_tracker(self) -> List[Dict[str, str]]:
        """Reads all rows from the textbook tracker CSV."""
        if not os.path.exists(self.tracker_csv):
            return []
        with open(self.tracker_csv, "r", encoding="utf-8") as f:
            reader = csv.DictReader(f)
            return list(reader)

    def save_tracker(self, rows: List[Dict[str, str]]):
        """Writes rows back to the textbook tracker CSV."""
        if not rows:
            return
        fieldnames = list(rows[0].keys())
        with open(self.tracker_csv, "w", encoding="utf-8", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(rows)

    def register_textbook(
        self,
        source_id: str,
        standard: int,
        subject: str,
        medium: str,
        term: str,
        academic_year: str,
        edition: str,
        title: str,
        rel_pdf_path: str,
        source_url: str,
        page_count: Optional[int] = None
    ) -> Dict[str, Any]:
        """Registers a new textbook or updates its checksum and collection status."""
        full_path = os.path.join(self.base_dir, rel_pdf_path)
        checksum = ""
        status = "Pending"

        if os.path.exists(full_path):
            checksum = self.calculate_sha256(full_path)
            status = "Collected"

        rows = self.load_tracker()
        found = False

        for r in rows:
            if r["source_id"] == source_id:
                r["checksum_sha256"] = checksum
                r["collection_status"] = status
                if page_count:
                    r["page_count"] = str(page_count)
                found = True
                break

        if not found:
            rows.append({
                "source_id": source_id,
                "standard": str(standard),
                "subject": subject,
                "medium": medium,
                "term": term,
                "academic_year": academic_year,
                "edition": edition,
                "title": title,
                "pdf_filename": rel_pdf_path,
                "source_url": source_url,
                "checksum_sha256": checksum,
                "page_count": str(page_count or ""),
                "collection_status": status,
                "extraction_status": "Pending",
                "review_status": "Pending",
                "import_status": "Pending",
                "download_date": datetime.now().strftime("%Y-%m-%d") if status == "Collected" else ""
            })

        self.save_tracker(rows)
        return {"source_id": source_id, "status": status, "checksum": checksum}

    def update_stage_status(self, source_id: str, stage: str, status_value: str):
        """Updates extraction_status, review_status, or import_status."""
        rows = self.load_tracker()
        for r in rows:
            if r["source_id"] == source_id:
                r[f"{stage}_status"] = status_value
                break
        self.save_tracker(rows)

