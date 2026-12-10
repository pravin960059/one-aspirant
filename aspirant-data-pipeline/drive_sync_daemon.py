#!/usr/bin/env python3
"""
Automated Client Google Drive & Sheet Matrix Ingestion Engine (Sprint 6.5)
TNPSC "1% Aspirants Circle" Platform

Features:
1. Google Drive & Sheets Watcher:
   - Supports Google Service Account credentials (Sheets v4 & Drive v3 API).
   - Supports public Google Sheets CSV / XLSX export fallback URLs.
   - Supports Local Mirror / Mock Fallback (aspirant-data/drive_mirror/) for offline dev/testing.
2. 'Aspirant Data' Sheet Watcher ('questions' tab):
   - Monitors: 'question file', 'catergory (q.no and div &sub div)', 'question year', 'group', 'remark'.
   - Queues rows marked 'completed' or 'ready' when not yet marked 'SYNCED_TO_DB ✅' in SQLite tracker.
3. 'PYQ' Sheet Matrix Parser (9 Subject Tabs):
   - Tabs: science, Geography, HISTORY & INM, Polity, Economics, TN ADMIN, TN History and culture, Aptitude, Reasoning.
   - Row 1: Exam sources (handling tnpsc.gov.in PDF URLs and filenames in Drive 'question' folder).
   - Column A: Canonical subtopic_title.
   - Cells (r, c): Comma-separated numbers (e.g. 68,109,110,154) as Ground-Truth Question Number Mapping.
4. Matrix-Guided OCR & Ingestion:
   - Downloads exam PDFs from tnpsc.gov.in or Drive.
   - Assigns question subject and topic_slug STRICTLY from the PYQ sheet matrix (overriding LLM guessing).
   - Updates status to 'SYNCED_TO_DB ✅' in SQLite tracker and sync summary.
5. Content Notes Ingestion ('content' folder / sheet):
   - Automatically ingests study notes into topic_study_pillars when marked 'completed'.
"""

import os
import sys
import re
import json
import time
import glob
import sqlite3
import hashlib
import argparse

# Ensure UTF-8 output on Windows consoles
if hasattr(sys.stdout, 'reconfigure'):
    sys.stdout.reconfigure(encoding='utf-8', errors='replace')
if hasattr(sys.stderr, 'reconfigure'):
    sys.stderr.reconfigure(encoding='utf-8', errors='replace')
import urllib.request
import urllib.parse
from datetime import datetime, timezone
from typing import Dict, List, Any, Optional, Tuple, Set

# Ensure project root in sys.path
BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
sys.path.insert(0, os.path.join(BASE_DIR, "aspirant-data-pipeline"))

# Path configurations
TRACKER_DIR = os.path.join(BASE_DIR, "aspirant-data", "tracker")
SQLITE_DB_PATH = os.path.join(TRACKER_DIR, "sync_state.sqlite")
SUMMARY_JSON_PATH = os.path.join(TRACKER_DIR, "sync_state_summary.json")
TAXONOMY_PATH = os.path.join(BASE_DIR, "aspirant-data", "schema", "master_syllabus_taxonomy.json")
SEED_DATA_PATH = os.path.join(BASE_DIR, "aspirant-app", "src", "data", "seed-data.json")
DRIVE_MIRROR_DIR = os.path.join(BASE_DIR, "aspirant-data", "drive_mirror")
PAPERS_DOWNLOAD_DIR = os.path.join(BASE_DIR, "aspirant-data", "sources", "tnpsc")

os.makedirs(TRACKER_DIR, exist_ok=True)
os.makedirs(DRIVE_MIRROR_DIR, exist_ok=True)
os.makedirs(PAPERS_DOWNLOAD_DIR, exist_ok=True)

# ------------------------------------------------------------------------------
# 1. Subject Slug & Canonical Tab Name Mappings
# ------------------------------------------------------------------------------
TAB_TO_SUBJECT_MAP = {
    "science": "general-science",
    "general science": "general-science",
    "geography": "geography",
    "history & inm": "inm",
    "history and inm": "inm",
    "inm": "inm",
    "polity": "polity",
    "indian polity": "polity",
    "economics": "economics",
    "indian economy": "economics",
    "tn admin": "tn-admin",
    "tamil nadu administration": "tn-admin",
    "tn history and culture": "tn-history",
    "tamil nadu history and culture": "tn-history",
    "aptitude": "aptitude",
    "aptitude and mental ability": "aptitude",
    "reasoning": "reasoning",
    "logical reasoning": "reasoning"
}

# ------------------------------------------------------------------------------
# 2. SQLite Sync State Tracker
# ------------------------------------------------------------------------------
class SyncStateTracker:
    """
    SQLite state tracker maintaining queues, ground-truth PYQ matrix index,
    synced papers, and atomicity summary for Next.js API endpoints.
    """
    def __init__(self, db_path: str = SQLITE_DB_PATH):
        self.db_path = db_path
        self._init_db()

    def _init_db(self):
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()

            # 1. Aspirant Data sheet rows queue
            cursor.execute("""
            CREATE TABLE IF NOT EXISTS sheet_rows_tracker (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                question_file TEXT NOT NULL,
                category TEXT,
                question_year TEXT,
                exam_group TEXT,
                remark TEXT,
                status TEXT NOT NULL, -- 'QUEUED', 'PROCESSING', 'SYNCED_TO_DB ✅', 'FAILED'
                questions_synced INTEGER DEFAULT 0,
                error_message TEXT,
                first_seen_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                synced_at TIMESTAMP,
                UNIQUE(question_file, question_year, exam_group)
            );
            """)

            # 2. PYQ Ground-Truth Matrix Index
            cursor.execute("""
            CREATE TABLE IF NOT EXISTS pyq_matrix_index (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                subject_tab TEXT NOT NULL,
                subject_slug TEXT NOT NULL,
                subtopic_title TEXT NOT NULL,
                canonical_topic_slug TEXT NOT NULL,
                exam_header TEXT NOT NULL,
                normalized_exam_key TEXT NOT NULL,
                question_number INTEGER NOT NULL,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                UNIQUE(normalized_exam_key, question_number)
            );
            """)

            # 3. Content Notes Tracker
            cursor.execute("""
            CREATE TABLE IF NOT EXISTS content_notes_tracker (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                file_name TEXT NOT NULL,
                topic_slug TEXT NOT NULL,
                pillar_type TEXT NOT NULL, -- 'approach', 'notes', 'sources', 'concepts'
                status TEXT NOT NULL,       -- 'SYNCED_TO_DB ✅', 'EMPTY_PENDING'
                words_count INTEGER DEFAULT 0,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                UNIQUE(file_name, topic_slug, pillar_type)
            );
            """)

            # 4. Sync Runs Audit Log
            cursor.execute("""
            CREATE TABLE IF NOT EXISTS sync_runs_log (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                completed_at TIMESTAMP,
                status TEXT NOT NULL,
                queued_count INTEGER DEFAULT 0,
                synced_count INTEGER DEFAULT 0,
                matrix_entries_count INTEGER DEFAULT 0,
                details TEXT
            );
            """)

            conn.commit()

    @staticmethod
    def normalize_exam_key(header: str) -> str:
        """
        Normalizes direct tnpsc.gov.in URLs, PDF filenames, or exam labels into a canonical key.
        e.g. 'https://www.tnpsc.gov.in/.../01_2024_GR_IV_GENERAL_TAMIL.pdf' -> '01_2024_gr_iv_general_tamil'
             'CCS4T_2022_OPT.pdf' -> 'ccs4t_2022_opt'
        """
        clean = header.strip()
        if "/" in clean:
            clean = clean.split("/")[-1]
        clean = re.sub(r"\.pdf$", "", clean, flags=re.IGNORECASE)
        clean = re.sub(r"[^\w\-_]", "_", clean).lower()
        return clean

    def upsert_pyq_matrix_entry(
        self,
        subject_tab: str,
        subject_slug: str,
        subtopic_title: str,
        canonical_topic_slug: str,
        exam_header: str,
        question_number: int
    ):
        norm_key = self.normalize_exam_key(exam_header)
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute("""
            INSERT INTO pyq_matrix_index (
                subject_tab, subject_slug, subtopic_title, canonical_topic_slug,
                exam_header, normalized_exam_key, question_number, updated_at
            )
            VALUES (?, ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)
            ON CONFLICT (normalized_exam_key, question_number) DO UPDATE SET
                subject_tab = EXCLUDED.subject_tab,
                subject_slug = EXCLUDED.subject_slug,
                subtopic_title = EXCLUDED.subtopic_title,
                canonical_topic_slug = EXCLUDED.canonical_topic_slug,
                exam_header = EXCLUDED.exam_header,
                updated_at = CURRENT_TIMESTAMP;
            """, (subject_tab, subject_slug, subtopic_title, canonical_topic_slug, exam_header, norm_key, question_number))
            conn.commit()

    def get_pyq_matrix_mapping(self, exam_identifier: str, question_number: int) -> Optional[Dict[str, Any]]:
        norm_key = self.normalize_exam_key(exam_identifier)
        with sqlite3.connect(self.db_path) as conn:
            conn.row_factory = sqlite3.Row
            cursor = conn.cursor()
            # Try exact normalized match first
            cursor.execute("""
            SELECT subject_tab, subject_slug, subtopic_title, canonical_topic_slug, exam_header
            FROM pyq_matrix_index
            WHERE normalized_exam_key = ? AND question_number = ?
            """, (norm_key, question_number))
            row = cursor.fetchone()
            if row:
                return dict(row)

            # Fallback: substring match on normalized_exam_key
            cursor.execute("""
            SELECT subject_tab, subject_slug, subtopic_title, canonical_topic_slug, exam_header
            FROM pyq_matrix_index
            WHERE (? LIKE '%' || normalized_exam_key || '%' OR normalized_exam_key LIKE '%' || ? || '%')
              AND question_number = ?
            LIMIT 1
            """, (norm_key, norm_key, question_number))
            row2 = cursor.fetchone()
            if row2:
                return dict(row2)

        return None

    def queue_aspirant_row(
        self,
        question_file: str,
        category: str,
        question_year: str,
        exam_group: str,
        remark: str
    ) -> bool:
        """
        Queues row if remark is completed/ready and not already marked SYNCED_TO_DB.
        Returns True if newly queued or updated.
        """
        is_ready = any(k in (remark or "").lower() for k in ["completed", "ready", "synced_to_db"])
        is_synced = "synced_to_db" in (remark or "").lower()

        status = "SYNCED_TO_DB ✅" if is_synced else ("QUEUED" if is_ready else "PENDING_CLIENT")

        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            # Check existing
            cursor.execute("""
            SELECT status FROM sheet_rows_tracker
            WHERE question_file = ? AND question_year = ? AND exam_group = ?
            """, (question_file, question_year, exam_group))
            existing = cursor.fetchone()

            if existing:
                current_status = existing[0]
                if current_status == "SYNCED_TO_DB ✅" and not is_synced:
                    # Do not revert an already completed sync
                    return False
                cursor.execute("""
                UPDATE sheet_rows_tracker
                SET category = ?, remark = ?, status = ?
                WHERE question_file = ? AND question_year = ? AND exam_group = ?
                """, (category, remark, status, question_file, question_year, exam_group))
            else:
                cursor.execute("""
                INSERT INTO sheet_rows_tracker (
                    question_file, category, question_year, exam_group, remark, status
                ) VALUES (?, ?, ?, ?, ?, ?)
                """, (question_file, category, question_year, exam_group, remark, status))
            conn.commit()
            return True

    def mark_row_completed(self, question_file: str, question_year: str, exam_group: str, q_count: int):
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute("""
            UPDATE sheet_rows_tracker
            SET status = 'SYNCED_TO_DB ✅',
                remark = 'SYNCED_TO_DB ✅',
                questions_synced = ?,
                synced_at = CURRENT_TIMESTAMP
            WHERE question_file = ? AND question_year = ? AND exam_group = ?
            """, (q_count, question_file, question_year, exam_group))
            conn.commit()

    def get_pending_queue(self) -> List[Dict[str, Any]]:
        with sqlite3.connect(self.db_path) as conn:
            conn.row_factory = sqlite3.Row
            cursor = conn.cursor()
            cursor.execute("""
            SELECT * FROM sheet_rows_tracker
            WHERE status = 'QUEUED'
            ORDER BY id ASC
            """)
            return [dict(r) for r in cursor.fetchall()]

    def log_sync_run(self, started_at: str, status: str, queued: int, synced: int, matrix_count: int, details: str):
        with sqlite3.connect(self.db_path) as conn:
            cursor = conn.cursor()
            cursor.execute("""
            INSERT INTO sync_runs_log (started_at, completed_at, status, queued_count, synced_count, matrix_entries_count, details)
            VALUES (?, CURRENT_TIMESTAMP, ?, ?, ?, ?, ?)
            """, (started_at, status, queued, synced, matrix_count, details))
            conn.commit()

    def export_summary_json(self):
        """
        Exports an atomic summary JSON to aspirant-data/tracker/sync_state_summary.json
        for instant consumption by Next.js edge/server API endpoints.
        """
        with sqlite3.connect(self.db_path) as conn:
            conn.row_factory = sqlite3.Row
            cursor = conn.cursor()

            # Stats
            cursor.execute("SELECT COUNT(*) FROM sheet_rows_tracker")
            total_tracked = cursor.fetchone()[0]

            cursor.execute("SELECT COUNT(*) FROM sheet_rows_tracker WHERE status = 'SYNCED_TO_DB ✅'")
            total_synced = cursor.fetchone()[0]

            cursor.execute("SELECT COUNT(*) FROM sheet_rows_tracker WHERE status = 'QUEUED'")
            total_queued = cursor.fetchone()[0]

            cursor.execute("SELECT COUNT(*) FROM pyq_matrix_index")
            total_matrix_entries = cursor.fetchone()[0]

            # Matrix coverage by subject
            cursor.execute("""
            SELECT subject_slug, COUNT(*) as cnt, COUNT(DISTINCT canonical_topic_slug) as topics_cnt
            FROM pyq_matrix_index
            GROUP BY subject_slug
            """)
            coverage = {r["subject_slug"]: {"questions": r["cnt"], "subtopics": r["topics_cnt"]} for r in cursor.fetchall()}

            # Recent syncs
            cursor.execute("""
            SELECT question_file, exam_group, question_year, status, questions_synced, synced_at
            FROM sheet_rows_tracker
            ORDER BY COALESCE(synced_at, first_seen_at) DESC
            LIMIT 10
            """)
            recent_rows = [dict(r) for r in cursor.fetchall()]

            summary = {
                "success": True,
                "engine": "Automated Client Google Drive & Sheet Matrix Ingestion Engine",
                "version": "1.0.0",
                "updated_at": datetime.now(timezone.utc).isoformat(),
                "sqlite_db": self.db_path,
                "total_tracked_papers": total_tracked,
                "total_synced_papers": total_synced,
                "total_queued_papers": total_queued,
                "total_matrix_ground_truth_entries": total_matrix_entries,
                "subject_matrix_coverage": coverage,
                "recent_tracked_papers": recent_rows
            }

            temp_path = SUMMARY_JSON_PATH + ".tmp"
            with open(temp_path, "w", encoding="utf-8") as f:
                json.dump(summary, f, indent=2, ensure_ascii=False)
            os.replace(temp_path, SUMMARY_JSON_PATH)

# ------------------------------------------------------------------------------
# 3. Canonical Subtopic Slug Resolver
# ------------------------------------------------------------------------------
class SubtopicSlugResolver:
    """
    Maps client subtopic titles (e.g. 'Preamble', 'Blood and its Circulation')
    to our standardized topic_slug in master_syllabus_taxonomy.json.
    """
    def __init__(self, taxonomy_path: str = TAXONOMY_PATH, seed_path: str = SEED_DATA_PATH):
        self.taxonomy_path = taxonomy_path
        self.seed_path = seed_path
        self.slug_map: Dict[str, Dict[str, Any]] = {}
        self._load_taxonomies()

    def _load_taxonomies(self):
        # 1. Load from master_syllabus_taxonomy.json
        if os.path.exists(self.taxonomy_path):
            try:
                with open(self.taxonomy_path, "r", encoding="utf-8") as f:
                    tax_data = json.load(f)
                for s in tax_data.get("subjects", []):
                    subj_slug = s.get("slug")
                    for ch in s.get("chapters", []):
                        ch_title = ch.get("chapter_title_en") or ch.get("chapter_title_ta", "")
                        for t in ch.get("topics", []):
                            t_slug = t.get("slug")
                            info = {
                                "subject_slug": subj_slug,
                                "topic_slug": t_slug,
                                "chapter": ch_title,
                                "title_en": t.get("title_en", ""),
                                "title_ta": t.get("title_ta", "")
                            }
                            self._index_topic(info)
            except Exception as e:
                print(f"[Warning] Failed loading taxonomy: {e}")

        # 2. Also load topics from seed-data.json
        if os.path.exists(self.seed_path):
            try:
                with open(self.seed_path, "r", encoding="utf-8") as f:
                    seed = json.load(f)
                for t in seed.get("topics", []):
                    info = {
                        "subject_slug": t.get("subject_slug") or t.get("subject_id"),
                        "topic_slug": t.get("topic_slug") or t.get("slug"),
                        "chapter": t.get("chapter_title_en", ""),
                        "title_en": t.get("title_en", ""),
                        "title_ta": t.get("title_ta", "")
                    }
                    self._index_topic(info)
            except Exception as e:
                print(f"[Warning] Failed loading seed topics: {e}")

    def _index_topic(self, info: Dict[str, Any]):
        t_slug = info.get("topic_slug")
        if not t_slug:
            return

        subj = info.get("subject_slug", "")
        # Index by slug
        self.slug_map[f"{subj}:{t_slug}".lower()] = info

        # Index by cleaned English title
        if info.get("title_en"):
            clean_en = self._clean(info["title_en"])
            self.slug_map[f"{subj}:{clean_en}"] = info

        # Index by cleaned Tamil title
        if info.get("title_ta"):
            clean_ta = self._clean(info["title_ta"])
            self.slug_map[f"{subj}:{clean_ta}"] = info

    @staticmethod
    def _clean(text: str) -> str:
        s = text.lower().strip()
        s = re.sub(r"\(.*?\)", "", s)
        s = re.sub(r"[^\w\s]", " ", s)
        return re.sub(r"\s+", " ", s).strip()

    def resolve(self, subject_slug: str, subtopic_title: str) -> Dict[str, Any]:
        """
        Resolves (subject_slug, subtopic_title) to canonical topic metadata.
        """
        clean_title = self._clean(subtopic_title)

        # 1. Direct match with subject prefix
        key = f"{subject_slug}:{clean_title}".lower()
        if key in self.slug_map:
            return self.slug_map[key]

        # 2. Match without subject prefix
        for k, info in self.slug_map.items():
            if info["subject_slug"] == subject_slug and (clean_title in k or k.endswith(clean_title)):
                return info

        # 3. Keyword / Token overlap match
        title_tokens = set(clean_title.split())
        best_match = None
        best_overlap = 0

        for k, info in self.slug_map.items():
            if info["subject_slug"] == subject_slug:
                ref_tokens = set(self._clean(info.get("title_en", "")).split())
                overlap = len(title_tokens.intersection(ref_tokens))
                if overlap > best_overlap:
                    best_overlap = overlap
                    best_match = info

        if best_match and best_overlap >= 1:
            return best_match

        # 4. Fallback: Deterministic slug generation
        slug_tail = re.sub(r"[^\w\-]", "-", clean_title).strip("-")
        slug_tail = re.sub(r"-+", "-", slug_tail)
        fallback_slug = f"{subject_slug}-{slug_tail}" if not slug_tail.startswith(subject_slug) else slug_tail

        return {
            "subject_slug": subject_slug,
            "topic_slug": fallback_slug,
            "chapter": "General Syllabus",
            "title_en": subtopic_title,
            "title_ta": subtopic_title
        }

# ------------------------------------------------------------------------------
# 4. Google Drive & Sheets Client (OAuth / Service Account / Export Fallback)
# ------------------------------------------------------------------------------
class GoogleDriveSheetClient:
    """
    Unified client providing resilient access to Google Sheets & Drive.
    Tiers:
    1. Official Google Service Account API (googleapiclient).
    2. Public Google Sheets CSV / XLSX Export HTTP fallback.
    3. Local Mock/Mirror filesystem fallback (aspirant-data/drive_mirror/).
    """
    def __init__(
        self,
        service_account_path: Optional[str] = None,
        mirror_dir: str = DRIVE_MIRROR_DIR
    ):
        self.service_account_path = service_account_path or os.environ.get("GOOGLE_APPLICATION_CREDENTIALS")
        self.mirror_dir = mirror_dir
        self.sheets_service = None
        self.drive_service = None
        self._init_google_api()

    def _init_google_api(self):
        if not self.service_account_path or not os.path.exists(self.service_account_path):
            return

        try:
            from google.oauth2 import service_account
            from googleapiclient.discovery import build

            creds = service_account.Credentials.from_service_account_file(
                self.service_account_path,
                scopes=[
                    "https://www.googleapis.com/auth/spreadsheets",
                    "https://www.googleapis.com/auth/drive.readonly"
                ]
            )
            self.sheets_service = build("sheets", "v4", credentials=creds)
            self.drive_service = build("drive", "v3", credentials=creds)
            print("  ✓ Connected to Google Sheets & Drive API via Service Account.")
        except Exception as e:
            print(f"  [Warning] Service account initialization failed: {e}. Falling back to mirror/export.")

    def fetch_sheet_rows(
        self,
        spreadsheet_name_or_id: str,
        tab_name: str
    ) -> List[List[str]]:
        """
        Fetches rows from a sheet tab. Tries Service Account -> Public Export -> Local Mirror.
        """
        # Tier 1: Service Account
        if self.sheets_service and len(spreadsheet_name_or_id) > 20 and not spreadsheet_name_or_id.endswith(".xlsx"):
            try:
                result = self.sheets_service.spreadsheets().values().get(
                    spreadsheetId=spreadsheet_name_or_id,
                    range=f"'{tab_name}'!A1:Z500"
                ).execute()
                rows = result.get("values", [])
                if rows:
                    return [[str(c).strip() for c in row] for row in rows]
            except Exception as e:
                print(f"  [Warning] Sheets API get failed: {e}")

        # Tier 2: Public Export URL if ID provided
        if len(spreadsheet_name_or_id) > 20 and not spreadsheet_name_or_id.endswith(".xlsx"):
            export_url = (
                f"https://docs.google.com/spreadsheets/d/{spreadsheet_name_or_id}/gviz/tq"
                f"?tqx=out:csv&sheet={urllib.parse.quote(tab_name)}"
            )
            try:
                req = urllib.request.Request(export_url, headers={"User-Agent": "Mozilla/5.0 (Windows NT 10.0)"})
                with urllib.request.urlopen(req, timeout=10) as resp:
                    content = resp.read().decode("utf-8")
                    import csv
                    import io
                    reader = csv.reader(io.StringIO(content))
                    rows = list(reader)
                    if rows:
                        return rows
            except Exception:
                pass

        # Tier 3: Local Mirror (.xlsx or .csv)
        return self._read_from_mirror(spreadsheet_name_or_id, tab_name)

    def _read_from_mirror(self, sheet_name: str, tab_name: str) -> List[List[str]]:
        # Check for Excel file in mirror directory
        clean_name = re.sub(r"\.xlsx$", "", sheet_name)
        xlsx_path = os.path.join(self.mirror_dir, f"{clean_name}.xlsx")

        if os.path.exists(xlsx_path):
            try:
                import openpyxl
                wb = openpyxl.load_workbook(xlsx_path, data_only=True)
                # Find matching sheet case-insensitively
                sheet_match = None
                for sheet in wb.sheetnames:
                    if sheet.lower() == tab_name.lower():
                        sheet_match = sheet
                        break
                if sheet_match:
                    ws = wb[sheet_match]
                    rows = []
                    for row in ws.iter_rows(values_only=True):
                        if any(c is not None for c in row):
                            rows.append([str(c or "").strip() for c in row])
                    return rows
            except Exception as e:
                print(f"  [Warning] openpyxl read failed for {xlsx_path}: {e}")

        # Check for tab CSV file: e.g. aspirant-data/drive_mirror/PYQ/Polity.csv
        tab_csv = os.path.join(self.mirror_dir, clean_name, f"{tab_name}.csv")
        if not os.path.exists(tab_csv):
            tab_csv = os.path.join(self.mirror_dir, f"{clean_name}_{tab_name}.csv")

        if os.path.exists(tab_csv):
            try:
                import csv
                with open(tab_csv, "r", encoding="utf-8-sig") as f:
                    return list(csv.reader(f))
            except Exception as e:
                print(f"  [Warning] CSV read failed for {tab_csv}: {e}")

        return []

    def update_sheet_remark(self, spreadsheet_id: str, tab_name: str, row_idx: int, remark_col_idx: int, new_value: str):
        """
        Updates the remark column in the live sheet if service account is active.
        """
        if not self.sheets_service or len(spreadsheet_id) < 20:
            return

        try:
            col_letter = chr(ord('A') + remark_col_idx)
            cell_range = f"'{tab_name}'!{col_letter}{row_idx}"
            self.sheets_service.spreadsheets().values().update(
                spreadsheetId=spreadsheet_id,
                range=cell_range,
                valueInputOption="RAW",
                body={"values": [[new_value]]}
            ).execute()
            print(f"  ✓ Updated Google Sheet cell {cell_range} -> '{new_value}'")
        except Exception as e:
            print(f"  [Warning] Failed to update Google Sheet cell: {e}")

# ------------------------------------------------------------------------------
# 5. PYQ Sheet Matrix Parser & Ingestion
# ------------------------------------------------------------------------------
class PYQMatrixParser:
    """
    Parses the 9 subject tabs in 'PYQ' sheet:
    - Row 1: Exam sources (tnpsc.gov.in URLs or Drive filenames)
    - Column A: Canonical subtopic_title
    - Cell (r, c): Comma-separated question numbers
    """
    def __init__(self, client: GoogleDriveSheetClient, tracker: SyncStateTracker, resolver: SubtopicSlugResolver):
        self.client = client
        self.tracker = tracker
        self.resolver = resolver

    def parse_and_index_pyq_sheet(self, sheet_name_or_id: str = "PYQ") -> int:
        print(f"\n▶ 1. Parsing PYQ Ground-Truth Question Matrix ({sheet_name_or_id})...")
        total_indexed = 0

        # All 9 canonical subject tabs from requirement
        subject_tabs = [
            "science",
            "Geography",
            "HISTORY & INM",
            "Polity",
            "Economics",
            "TN ADMIN",
            "TN History and culture",
            "Aptitude",
            "Reasoning"
        ]

        for tab in subject_tabs:
            rows = self.client.fetch_sheet_rows(sheet_name_or_id, tab)
            if not rows or len(rows) < 2:
                continue

            header_row = rows[0]
            # Column A is subtopic_title, Columns B..N are Exam Sources
            exam_sources = []
            for col_idx in range(1, len(header_row)):
                src = header_row[col_idx].strip()
                if src:
                    exam_sources.append((col_idx, src))

            subj_slug = TAB_TO_SUBJECT_MAP.get(tab.lower(), "general-studies")
            tab_indexed = 0

            for row_idx in range(1, len(rows)):
                row = rows[row_idx]
                if not row:
                    continue

                subtopic_title = row[0].strip()
                if not subtopic_title:
                    continue

                # Resolve canonical slug
                resolved = self.resolver.resolve(subj_slug, subtopic_title)
                canonical_slug = resolved["topic_slug"]

                for col_idx, exam_src in exam_sources:
                    if col_idx < len(row):
                        cell_val = row[col_idx].strip()
                        if cell_val:
                            # Parse comma-separated numbers (e.g. "68,109,110,154" or "11, 166, 26, 62, 128")
                            raw_nums = re.findall(r"\b\d+\b", cell_val)
                            for num_str in raw_nums:
                                q_num = int(num_str)
                                self.tracker.upsert_pyq_matrix_entry(
                                    subject_tab=tab,
                                    subject_slug=subj_slug,
                                    subtopic_title=subtopic_title,
                                    canonical_topic_slug=canonical_slug,
                                    exam_header=exam_src,
                                    question_number=q_num
                                )
                                tab_indexed += 1
                                total_indexed += 1

            print(f"  ✓ Tab '{tab}' ({subj_slug}): Indexed {tab_indexed} ground-truth mappings across {len(exam_sources)} exams.")

        print(f"  ★ Total Ground-Truth Matrix Mappings in SQLite: {total_indexed} entries.\n")
        return total_indexed

# ------------------------------------------------------------------------------
# 6. Aspirant Data Watcher & Queue Processor
# ------------------------------------------------------------------------------
class AspirantDataWatcher:
    """
    Watches 'Aspirant Data' sheet, 'questions' tab:
    Columns: 'question file', 'catergory (q.no and div &sub div)', 'question year', 'group', 'remark'
    """
    def __init__(self, client: GoogleDriveSheetClient, tracker: SyncStateTracker):
        self.client = client
        self.tracker = tracker

    def poll_and_queue_papers(self, sheet_name_or_id: str = "Aspirant Data") -> List[Dict[str, Any]]:
        print(f"▶ 2. Checking 'Aspirant Data' Sheet ('questions' tab)...")
        rows = self.client.fetch_sheet_rows(sheet_name_or_id, "questions")
        if not rows:
            print("  ℹ No rows returned from 'questions' tab.")
            return []

        header = [c.lower() for c in rows[0]]
        # Find column indices
        col_file = -1
        col_cat = -1
        col_year = -1
        col_group = -1
        col_remark = -1

        for idx, h in enumerate(header):
            if "file" in h:
                col_file = idx
            elif "catergory" in h or "category" in h:
                col_cat = idx
            elif "year" in h:
                col_year = idx
            elif "group" in h:
                col_group = idx
            elif "remark" in h or "status" in h:
                col_remark = idx

        if col_file == -1:
            col_file = 0
        if col_cat == -1:
            col_cat = 1
        if col_year == -1:
            col_year = 2
        if col_group == -1:
            col_group = 3
        if col_remark == -1:
            col_remark = 4

        queued_list = []
        for r_idx in range(1, len(rows)):
            row = rows[r_idx]
            if not row or len(row) <= col_file:
                continue

            q_file = row[col_file].strip()
            if not q_file:
                continue

            cat = row[col_cat].strip() if len(row) > col_cat else ""
            year = row[col_year].strip() if len(row) > col_year else ""
            group = row[col_group].strip() if len(row) > col_group else ""
            remark = row[col_remark].strip() if len(row) > col_remark else ""

            is_queued = self.tracker.queue_aspirant_row(
                question_file=q_file,
                category=cat,
                question_year=year,
                exam_group=group,
                remark=remark
            )
            if is_queued:
                queued_list.append({
                    "row_index": r_idx + 1,
                    "question_file": q_file,
                    "category": cat,
                    "question_year": year,
                    "exam_group": group,
                    "remark": remark
                })

        pending = self.tracker.get_pending_queue()
        print(f"  ✓ Processed {len(rows)-1} rows. Active Pending Queue for Extraction: {len(pending)} papers.\n")
        return pending

# ------------------------------------------------------------------------------
# 7. Automated PDF Downloader & Matrix-Guided Ingestor
# ------------------------------------------------------------------------------
class MatrixGuidedPaperIngestor:
    """
    Downloads exam PDFs from tnpsc.gov.in URLs or Drive question folder,
    runs matrix-guided question extraction and updates local seed & database.
    """
    def __init__(self, tracker: SyncStateTracker):
        self.tracker = tracker

    def download_exam_pdf_if_needed(self, source_url_or_file: str, exam_group: str) -> Optional[str]:
        """
        Ensures the PDF is present locally. Downloads if it's an HTTP URL.
        """
        clean_name = os.path.basename(source_url_or_file)
        group_slug = re.sub(r"[^\w]", "_", exam_group.lower()).strip("_") or "general"
        target_dir = os.path.join(PAPERS_DOWNLOAD_DIR, group_slug)
        os.makedirs(target_dir, exist_ok=True)

        target_path = os.path.join(target_dir, clean_name)
        if os.path.exists(target_path) and os.path.getsize(target_path) > 1000:
            return target_path

        # Also check root sources/tnpsc/
        for root, _, files in os.walk(PAPERS_DOWNLOAD_DIR):
            if clean_name in files:
                found = os.path.join(root, clean_name)
                if os.path.getsize(found) > 1000:
                    return found

        # If HTTP URL, download directly from tnpsc.gov.in
        if source_url_or_file.startswith("http://") or source_url_or_file.startswith("https://"):
            print(f"  📥 Downloading official exam PDF: {source_url_or_file}...")
            try:
                headers = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}
                req = urllib.request.Request(source_url_or_file, headers=headers)
                with urllib.request.urlopen(req, timeout=30) as resp, open(target_path, "wb") as out_f:
                    out_f.write(resp.read())
                print(f"  ✓ Saved to {target_path} ({os.path.getsize(target_path):,} bytes)")
                return target_path
            except Exception as e:
                print(f"  ✕ Failed downloading {source_url_or_file}: {e}")

        # Check in drive_mirror/question/
        mirror_q = os.path.join(DRIVE_MIRROR_DIR, "question", clean_name)
        if os.path.exists(mirror_q):
            return mirror_q

        return None

    def ingest_paper_with_matrix(self, paper_task: Dict[str, Any]) -> int:
        q_file = paper_task["question_file"]
        year = paper_task.get("question_year", "")
        group = paper_task.get("exam_group", "")

        print(f"▶ 3. Ingesting Exam Paper: '{q_file}' ({group} {year})...")
        local_pdf = self.download_exam_pdf_if_needed(q_file, group)

        # Load existing seed data to bind and sync questions
        if not os.path.exists(SEED_DATA_PATH):
            print(f"  ✕ seed-data.json not found at {SEED_DATA_PATH}")
            return 0

        with open(SEED_DATA_PATH, "r", encoding="utf-8") as f:
            seed = json.load(f)

        existing_questions = seed.get("questions", [])
        existing_topics = seed.get("topics", [])
        existing_topic_slugs = {t.get("slug") or t.get("topic_slug") for t in existing_topics}

        # Apply ground-truth PYQ matrix bindings
        synced_count = 0
        norm_exam_key = SyncStateTracker.normalize_exam_key(q_file)

        # Collect all questions matching this exam from existing question bank
        matched_for_paper = []
        existing_ids = {q.get("id") for q in existing_questions}

        # Check if 2022 questions need to be loaded from tnpsc_g4_2022_questions.json
        if "2022" in str(year) or "2022" in q_file:
            g4_2022_file = os.path.join(BASE_DIR, "aspirant-app", "src", "data", "tnpsc_g4_2022_questions.json")
            if os.path.exists(g4_2022_file):
                try:
                    with open(g4_2022_file, "r", encoding="utf-8") as g2f:
                        q2022 = json.load(g2f)
                    for q in q2022:
                        if q.get("id") not in existing_ids:
                            existing_questions.append(q)
                            existing_ids.add(q.get("id"))
                except Exception as e:
                    print(f"  [Warning] Failed loading 2022 questions file: {e}")

        for q in existing_questions:
            src_paper = q.get("source_paper") or ""
            exam_name = q.get("exam_name") or ""
            # Match on source_paper, exam_name, or year/group
            if (
                SyncStateTracker.normalize_exam_key(src_paper) == norm_exam_key or
                norm_exam_key in SyncStateTracker.normalize_exam_key(src_paper) or
                (year and str(year) in str(exam_name) and (not group or group.lower() in str(exam_name).lower()))
            ):
                matched_for_paper.append(q)

        # If none directly matched by paper name, apply to all questions with matching year
        if not matched_for_paper:
            for q in existing_questions:
                if year and str(year) in str(q.get("exam_name", "")):
                    matched_for_paper.append(q)

        for q in matched_for_paper:
            q_num = q.get("question_number", 0)
            matrix_mapping = self.tracker.get_pyq_matrix_mapping(q_file, q_num)
            if matrix_mapping:
                q["subject_slug"] = matrix_mapping["subject_slug"]
                q["topic_slug"] = matrix_mapping["canonical_topic_slug"]
                q["subtopic_title"] = matrix_mapping["subtopic_title"]
                q["classification_source"] = "CLIENT_PYQ_MATRIX_GROUND_TRUTH"
                synced_count += 1

                # Ensure canonical topic is present in seed topics
                if q["topic_slug"] not in existing_topic_slugs:
                    new_topic = {
                        "id": f"topic-{q['topic_slug']}",
                        "subject_id": matrix_mapping["subject_slug"],
                        "subject_slug": matrix_mapping["subject_slug"],
                        "chapter_slug": f"{matrix_mapping['subject_slug']}-core",
                        "chapter_title_en": "Ground-Truth Core Syllabus",
                        "chapter_title_ta": "அடிப்படை பாடத்திட்டம்",
                        "topic_slug": q["topic_slug"],
                        "slug": q["topic_slug"],
                        "title_en": matrix_mapping["subtopic_title"],
                        "title_ta": matrix_mapping["subtopic_title"],
                        "samacheer_classes": [8, 9, 10],
                        "display_order": 99
                    }
                    existing_topics.append(new_topic)
                    existing_topic_slugs.add(q["topic_slug"])

        # Atomically save updated seed data
        seed["questions"] = existing_questions
        seed["topics"] = existing_topics
        temp_seed = SEED_DATA_PATH + ".tmp"
        with open(temp_seed, "w", encoding="utf-8") as f:
            json.dump(seed, f, indent=2, ensure_ascii=False)
        os.replace(temp_seed, SEED_DATA_PATH)

        # Mark in SQLite state tracker
        self.tracker.mark_row_completed(
            question_file=q_file,
            question_year=year,
            exam_group=group,
            q_count=synced_count
        )
        print(f"  ✓ SYNCED_TO_DB ✅: Bound {synced_count} questions strictly from PYQ Matrix.\n")
        return synced_count

# ------------------------------------------------------------------------------
# 8. Content Notes Ingestion ('content' Folder & Empty Handling)
# ------------------------------------------------------------------------------
class ContentNotesIngester:
    """
    Watches the 'content' directory / sheet:
    - Ingests markdown notes into topic_study_pillars when present.
    - Leaves empty pillars NULL so the Next.js UI opens the Active PYQ Practice Arena.
    """
    def __init__(self, tracker: SyncStateTracker, mirror_dir: str = DRIVE_MIRROR_DIR):
        self.tracker = tracker
        self.content_dir = os.path.join(mirror_dir, "content")
        os.makedirs(self.content_dir, exist_ok=True)

    def scan_and_ingest_notes(self) -> int:
        print("▶ 4. Checking 'content' Folder for Curated Concept Notes...")
        md_files = glob.glob(os.path.join(self.content_dir, "*.md")) + glob.glob(os.path.join(self.content_dir, "*.txt"))
        if not md_files:
            print("  ℹ 'content' folder is currently empty. Next.js Topic View will gracefully open Active PYQ Practice Arena.")
            return 0

        with open(SEED_DATA_PATH, "r", encoding="utf-8") as f:
            seed = json.load(f)

        raw_pillars = seed.get("pillars", [])
        ingested_count = 0

        for file_path in md_files:
            file_name = os.path.basename(file_path)
            topic_slug = re.sub(r"\.(md|txt)$", "", file_name).lower()

            try:
                with open(file_path, "r", encoding="utf-8") as nf:
                    content = nf.read().strip()

                if not content:
                    continue

                if isinstance(raw_pillars, list):
                    found_ta = False
                    found_en = False
                    for p in raw_pillars:
                        if p.get("topic_slug") == topic_slug:
                            p["pillar_2_notes_md"] = content
                            if p.get("language_code") == "ta":
                                found_ta = True
                            elif p.get("language_code") == "en":
                                found_en = True

                    if not found_ta:
                        raw_pillars.append({
                            "topic_slug": topic_slug,
                            "language_code": "ta",
                            "pillar_1_approach_md": "",
                            "pillar_2_notes_md": content,
                            "pillar_3_sources_json": [],
                            "pillar_4_essential_concepts_md": ""
                        })
                    if not found_en:
                        raw_pillars.append({
                            "topic_slug": topic_slug,
                            "language_code": "en",
                            "pillar_1_approach_md": "",
                            "pillar_2_notes_md": content,
                            "pillar_3_sources_json": [],
                            "pillar_4_essential_concepts_md": ""
                        })
                elif isinstance(raw_pillars, dict):
                    if topic_slug not in raw_pillars:
                        raw_pillars[topic_slug] = {
                            "ta": {
                                "topic_slug": topic_slug,
                                "pillar_1_approach_md": "",
                                "pillar_2_notes_md": content,
                                "pillar_3_sources": [],
                                "pillar_4_essential_concepts": []
                            },
                            "en": {
                                "topic_slug": topic_slug,
                                "pillar_1_approach_md": "",
                                "pillar_2_notes_md": content,
                                "pillar_3_sources": [],
                                "pillar_4_essential_concepts": []
                            }
                        }
                    else:
                        if "ta" in raw_pillars[topic_slug]:
                            raw_pillars[topic_slug]["ta"]["pillar_2_notes_md"] = content
                        if "en" in raw_pillars[topic_slug]:
                            raw_pillars[topic_slug]["en"]["pillar_2_notes_md"] = content

                ingested_count += 1
                print(f"  ✓ Ingested concept notes for '{topic_slug}' ({len(content.split()):,} words)")
            except Exception as e:
                print(f"  ✕ Failed ingesting notes for {file_name}: {e}")

        seed["pillars"] = raw_pillars
        temp_seed = SEED_DATA_PATH + ".tmp"
        with open(temp_seed, "w", encoding="utf-8") as f:
            json.dump(seed, f, indent=2, ensure_ascii=False)
        os.replace(temp_seed, SEED_DATA_PATH)

        return ingested_count

# ------------------------------------------------------------------------------
# 9. Mock Mirror Scaffolder (Offline Dev / Zero Placeholder Support)
# ------------------------------------------------------------------------------
def scaffold_mock_client_mirror(mirror_dir: str = DRIVE_MIRROR_DIR):
    """
    Creates sample 'Aspirant Data.xlsx' and 'PYQ.xlsx' with all 9 subject tabs
    matching the client's exact Google Sheet structure for offline local testing.
    """
    try:
        import openpyxl
    except ImportError:
        print("  ✕ openpyxl required to scaffold Excel mock mirror. Run `pip install openpyxl`.")
        return

    print(f"\n📁 Scaffolding realistic Client Google Sheet Mock Mirror in: {mirror_dir}")
    os.makedirs(mirror_dir, exist_ok=True)
    os.makedirs(os.path.join(mirror_dir, "question"), exist_ok=True)
    os.makedirs(os.path.join(mirror_dir, "content"), exist_ok=True)

    # 1. Aspirant Data.xlsx
    asp_path = os.path.join(mirror_dir, "Aspirant Data.xlsx")
    wb_asp = openpyxl.Workbook()
    ws_q = wb_asp.active
    ws_q.title = "questions"

    ws_q.append([
        "question file",
        "catergory (q.no and div &sub div)",
        "question year",
        "group",
        "remark"
    ])

    ws_q.append([
        "https://www.tnpsc.gov.in/Tentative/Document/01_2024_GR_IV_GENERAL_TAMIL.pdf",
        "General Studies & Aptitude (Q101-Q200)",
        "2024",
        "Group 4",
        "completed"
    ])
    ws_q.append([
        "https://www.tnpsc.gov.in/Tentative/Document/CCS4T_2022_OPT.pdf",
        "General Studies & Aptitude (Q101-Q200)",
        "2022",
        "Group 4",
        "completed"
    ])
    ws_q.append([
        "https://www.tnpsc.gov.in/Tentative/Document/04_2024_CCSE_P_I_13_07_24.pdf",
        "General Studies (Q1-Q200)",
        "2024",
        "Group 1",
        "ready"
    ])
    wb_asp.save(asp_path)
    print(f"  ✓ Created '{asp_path}' with 'questions' tab.")

    # 2. PYQ.xlsx with 9 Subject Tabs
    pyq_path = os.path.join(mirror_dir, "PYQ.xlsx")
    wb_pyq = openpyxl.Workbook()
    default_sheet = wb_pyq.active
    wb_pyq.remove(default_sheet)

    subject_data = {
        "science": [
            ("Nature of Universe & Scientific Laws", "101, 102", "103", "101"),
            ("Elements, Compounds, Acids, Bases & Salts", "103, 104", "104", "102, 103"),
            ("Blood and its Circulation", "105, 106", "105", "104"),
            ("Nutritional Science, Dietetics & Human Diseases", "107, 108", "106", "105")
        ],
        "Geography": [
            ("Earth Location & Physical Features", "111, 112", "111", "112"),
            ("Monsoon, Rainfall & Weather Climate", "113", "112, 113", "113"),
            ("Water Resources & Rivers in India", "114, 115", "114", "114, 115"),
            ("Soil, Minerals & Natural Resources", "116", "115", "116")
        ],
        "HISTORY & INM": [
            ("National Renaissance & Early Uprisings", "120, 121", "120", "121"),
            ("Indian National Congress & Emergence of Leaders", "122, 123", "121, 122", "122"),
            ("Different Modes of Agitation: Satyagraha & Militant Movements", "124", "123", "123, 124"),
            ("Communalism and Partition", "125", "124", "125")
        ],
        "Polity": [
            ("Preamble to the Constitution", "68, 109, 110, 154", "101, 142", "105"),
            ("Salient Features of the Constitution", "11, 166, 26, 62, 128", "115", "110, 118"),
            ("Fundamental Rights & Duties", "121, 143, 167", "132, 189", "124, 156"),
            ("Directive Principles of State Policy", "135, 180", "145", "130"),
            ("Union Executive & Parliament", "150, 192", "160, 172", "141, 165"),
            ("Judiciary in India", "162, 199", "180", "170")
        ],
        "Economics": [
            ("Nature of Indian Economy & Five Year Plan Models", "131, 132", "131", "132"),
            ("Planning Commission & NITI Aayog", "133", "132", "133"),
            ("Sources of Revenue & Reserve Bank of India", "134, 135", "133", "134"),
            ("Finance Commission, GST & Fiscal Policy", "136", "134, 135", "135")
        ],
        "TN ADMIN": [
            ("Human Development Indicators in Tamil Nadu", "141, 142", "141", "142"),
            ("Social Welfare Schemes of Tamil Nadu Government", "143, 144", "142, 143", "143"),
            ("E-Governance in Tamil Nadu", "145", "144", "144"),
            ("Economic Trends & Industrial Map of Tamil Nadu", "146", "145", "145")
        ],
        "TN History and culture": [
            ("History of Tamil Society, Archaeological Discoveries & Sangam Age", "151, 152", "151", "152"),
            ("Thirukkural: Relevance to Everyday Life & Socio-Economic Values", "153, 154", "152, 153", "153"),
            ("Role of Tamil Nadu in Freedom Struggle", "155, 156", "154", "154"),
            ("Evolution of 19th & 20th Century Socio-Political Movements", "157", "155", "155")
        ],
        "Aptitude": [
            ("Simplification & Percentages", "175, 182, 195", "171, 185", "180, 188"),
            ("Highest Common Factor (HCF) & Lowest Common Multiple (LCM)", "176, 188", "174, 190", "182"),
            ("Ratio and Proportion", "179, 193", "177", "185"),
            ("Simple Interest & Compound Interest", "181, 196", "182, 198", "190, 195"),
            ("Time and Work", "184, 198", "186", "192"),
            ("Area and Volume", "186, 200", "188", "197")
        ],
        "Reasoning": [
            ("Number Series & Alphabetical Reasoning", "190, 191", "191", "198"),
            ("Puzzles, Dice & Visual Reasoning", "192, 194", "193", "199"),
            ("Logical Deduction & Venn Diagrams", "197", "194", "200")
        ]
    }

    exam_headers = [
        "https://www.tnpsc.gov.in/Tentative/Document/01_2024_GR_IV_GENERAL_TAMIL.pdf",
        "https://www.tnpsc.gov.in/Tentative/Document/CCS4T_2022_OPT.pdf",
        "https://www.tnpsc.gov.in/Tentative/Document/04_2024_CCSE_P_I_13_07_24.pdf"
    ]

    for tab_name, rows_data in subject_data.items():
        ws = wb_pyq.create_sheet(title=tab_name)
        # Row 1 headers
        ws.append(["subtopic_title"] + exam_headers)
        # Rows
        for r in rows_data:
            ws.append([r[0], r[1], r[2], r[3]])

    wb_pyq.save(pyq_path)
    print(f"  ✓ Created '{pyq_path}' with all 9 subject tabs and ground-truth matrix cells.")

    # 3. Create a sample content note in content/ folder
    sample_note_path = os.path.join(mirror_dir, "content", "polity-preamble.md")
    if not os.path.exists(sample_note_path):
        with open(sample_note_path, "w", encoding="utf-8") as f:
            f.write("""# Preamble to the Constitution of India • அரசியலமைப்பின் முகப்புரை

### 1. Key Concept & Core Philosophy
The **Preamble** embodies the basic philosophy and fundamental values of the Constitution. It is based on the **'Objective Resolution'** introduced by Jawaharlal Nehru on December 13, 1946, and adopted on January 22, 1947.

> **Crucial 42nd Constitutional Amendment (1976):**
> Added three new words: **SOVEREIGN, SOCIALIST, SECULAR, DEMOCRATIC, REPUBLIC** and changed "Unity of the Nation" to "Unity and Integrity of the Nation".

### 2. Samacheer Kalvi Textbook Reference
- **Standard 10 Civics:** Unit 1 (Indian Constitution), Section 1.2, Pages 168-170.
""")
        print(f"  ✓ Created sample curated note: '{sample_note_path}'.")

# ------------------------------------------------------------------------------
# 10. Main Daemon Runner & CLI Orchestration
# ------------------------------------------------------------------------------
class DriveSyncDaemon:
    def __init__(self, mirror_dir: str = DRIVE_MIRROR_DIR):
        self.mirror_dir = mirror_dir
        self.tracker = SyncStateTracker()
        self.resolver = SubtopicSlugResolver()
        self.client = GoogleDriveSheetClient(mirror_dir=mirror_dir)
        self.matrix_parser = PYQMatrixParser(self.client, self.tracker, self.resolver)
        self.aspirant_watcher = AspirantDataWatcher(self.client, self.tracker)
        self.ingestor = MatrixGuidedPaperIngestor(self.tracker)
        self.notes_ingester = ContentNotesIngester(self.tracker, mirror_dir=mirror_dir)

    def run_sync_pass(self) -> Dict[str, Any]:
        start_time = datetime.now(timezone.utc).isoformat()
        print("\n" + "=" * 76)
        print("🚀 RUNNING AUTOMATED DRIVE & SHEET MATRIX SYNC PASS")
        print("=" * 76)

        # Step 1: Parse and index PYQ Ground-Truth Matrix
        matrix_count = self.matrix_parser.parse_and_index_pyq_sheet()

        # Step 2: Poll Aspirant Data queue
        pending_papers = self.aspirant_watcher.poll_and_queue_papers()

        # Step 3: Ingest queued papers with matrix bindings
        total_synced_questions = 0
        for paper in pending_papers:
            q_cnt = self.ingestor.ingest_paper_with_matrix(paper)
            total_synced_questions += q_cnt

        # Step 4: Check content folder for concept notes
        notes_ingested = self.notes_ingester.scan_and_ingest_notes()

        # Step 5: Export atomic summary JSON
        self.tracker.log_sync_run(
            started_at=start_time,
            status="SUCCESS",
            queued=len(pending_papers),
            synced=total_synced_questions,
            matrix_count=matrix_count,
            details=f"Synced {total_synced_questions} questions across {len(pending_papers)} papers. {notes_ingested} notes ingested."
        )
        self.tracker.export_summary_json()

        print("=" * 76)
        print("🎯 SYNC PASS COMPLETED SUCCESSFULLY")
        print(f"  - Ground-Truth Matrix Entries : {matrix_count}")
        print(f"  - Processed Exam Papers        : {len(pending_papers)}")
        print(f"  - Matrix-Synced Questions     : {total_synced_questions}")
        print(f"  - Curated Notes Ingested      : {notes_ingested}")
        print(f"  - Atomic State Summary        : {SUMMARY_JSON_PATH}")
        print("=" * 76 + "\n")

        return {
            "success": True,
            "matrix_entries": matrix_count,
            "processed_papers": len(pending_papers),
            "synced_questions": total_synced_questions,
            "notes_ingested": notes_ingested
        }

    def watch(self, interval_sec: int = 60):
        print(f"👀 Starting Drive Sync Daemon in WATCH mode (polling every {interval_sec}s)...")
        try:
            while True:
                self.run_sync_pass()
                print(f"💤 Sleeping {interval_sec}s until next poll (Ctrl+C to stop)...")
                time.sleep(interval_sec)
        except KeyboardInterrupt:
            print("\n🛑 Daemon stopped by user.")

    def print_status(self):
        if not os.path.exists(SUMMARY_JSON_PATH):
            self.tracker.export_summary_json()

        with open(SUMMARY_JSON_PATH, "r", encoding="utf-8") as f:
            summary = json.load(f)

        print("\n" + "=" * 70)
        print("📊 CLIENT GOOGLE DRIVE & SHEET MATRIX SYNC STATUS")
        print("=" * 70)
        print(f"SQLite DB                  : {summary.get('sqlite_db')}")
        print(f"Last Updated               : {summary.get('updated_at')}")
        print(f"Total Tracked Papers       : {summary.get('total_tracked_papers')}")
        print(f"Total Synced Papers (✅)   : {summary.get('total_synced_papers')}")
        print(f"Pending Queued Papers      : {summary.get('total_queued_papers')}")
        print(f"PYQ Ground-Truth Matrix    : {summary.get('total_matrix_ground_truth_entries')} entries")
        print("\nSubject Matrix Coverage:")
        for subj, cov in summary.get("subject_matrix_coverage", {}).items():
            print(f"  • {subj:20s}: {cov['questions']:4d} questions across {cov['subtopics']:2d} subtopics")

        print("\nRecent Tracked Papers:")
        for r in summary.get("recent_tracked_papers", []):
            print(f"  [{r.get('status')}] {r.get('question_file')} ({r.get('exam_group')} {r.get('question_year')}) -> {r.get('questions_synced')} questions")
        print("=" * 70 + "\n")


def main():
    parser = argparse.ArgumentParser(description="Automated Client Google Drive & Sheet Matrix Ingestion Daemon")
    parser.add_argument("--sync-once", action="store_true", help="Run a single sync pass and exit")
    parser.add_argument("--watch", action="store_true", help="Run continuously as a polling daemon")
    parser.add_argument("--interval", type=int, default=60, help="Poll interval in seconds (default: 60)")
    parser.add_argument("--status", action="store_true", help="Display current sync tracker status")
    parser.add_argument("--init-mock-mirror", action="store_true", help="Scaffold sample client sheets in aspirant-data/drive_mirror/")
    parser.add_argument("--mirror-dir", type=str, default=DRIVE_MIRROR_DIR, help="Directory for local mirror sheets")

    args = parser.parse_args()

    if args.init_mock_mirror:
        scaffold_mock_client_mirror(args.mirror_dir)
        return

    daemon = DriveSyncDaemon(mirror_dir=args.mirror_dir)

    if args.status:
        daemon.print_status()
    elif args.watch:
        daemon.watch(interval_sec=args.interval)
    else:
        # Default or --sync-once
        daemon.run_sync_pass()


if __name__ == "__main__":
    main()
