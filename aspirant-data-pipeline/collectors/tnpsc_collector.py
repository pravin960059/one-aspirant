import os
import csv
import hashlib
from typing import List, Dict, Any, Optional
from datetime import datetime

class TNPSCCollector:
    """
    Manages the collection, checksum verification, and cataloging of TNPSC Question Papers & Answer Keys.
    Supports Group 1, Group 2, Group 2A, Group 4, and other examinations.
    """

    def __init__(self, tracker_csv: str = "aspirant-data/tracker/tnpsc_papers_tracker.csv", base_dir: str = "aspirant-data"):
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
        """Reads all rows from the TNPSC papers tracker CSV."""
        if not os.path.exists(self.tracker_csv):
            return []
        with open(self.tracker_csv, "r", encoding="utf-8") as f:
            reader = csv.DictReader(f)
            return list(reader)

    def save_tracker(self, rows: List[Dict[str, str]]):
        """Writes rows back to the TNPSC tracker CSV."""
        if not rows:
            return
        fieldnames = list(rows[0].keys())
        with open(self.tracker_csv, "w", encoding="utf-8", newline="") as f:
            writer = csv.DictWriter(f, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(rows)

    def register_paper(
        self,
        source_id: str,
        exam_group: str,
        exam_name: str,
        exam_year: int,
        exam_date: str,
        paper_name: str,
        language: str,
        rel_pdf_path: str,
        rel_answer_key_path: str,
        source_url: str,
        question_count: int = 200
    ) -> Dict[str, Any]:
        """Registers a question paper or updates its checksum and collection status."""
        full_pdf_path = os.path.join(self.base_dir, rel_pdf_path)
        checksum = ""
        status = "Pending"

        if os.path.exists(full_pdf_path):
            checksum = self.calculate_sha256(full_pdf_path)
            status = "Collected"

        rows = self.load_tracker()
        found = False

        for r in rows:
            if r["source_id"] == source_id:
                r["checksum_sha256"] = checksum
                r["collection_status"] = status
                found = True
                break

        if not found:
            rows.append({
                "source_id": source_id,
                "exam_group": exam_group,
                "exam_name": exam_name,
                "exam_year": str(exam_year),
                "exam_date": exam_date,
                "paper_name": paper_name,
                "language": language,
                "pdf_filename": rel_pdf_path,
                "answer_key_filename": rel_answer_key_path,
                "question_count": str(question_count),
                "source_url": source_url,
                "checksum_sha256": checksum,
                "collection_status": status,
                "extraction_status": "Pending",
                "review_status": "Pending",
                "import_status": "Pending",
                "download_date": datetime.now().strftime("%Y-%m-%d") if status == "Collected" else ""
            })

        self.save_tracker(rows)
        return {"source_id": source_id, "status": status, "checksum": checksum}

    def update_stage_status(self, source_id: str, stage: str, status_value: str):
        rows = self.load_tracker()
        for r in rows:
            if r["source_id"] == source_id:
                r[f"{stage}_status"] = status_value
                break
        self.save_tracker(rows)

