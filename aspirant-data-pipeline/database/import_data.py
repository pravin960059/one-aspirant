import os
import json
import uuid
from typing import Dict, Any, List, Optional
try:
    from .supabase_client import SupabaseClientWrapper
except ImportError:
    from database.supabase_client import SupabaseClientWrapper

class SyllabusImporter:
    """
    Imports structured syllabus data (Standards, Subjects, Terms, Units, Chapters, Topics, Concepts)
    and Source Documents into Supabase PostgreSQL.
    Provides dual operation:
    1. Direct live Supabase API insertion if credentials exist.
    2. SQL DDL / DML migration generator that can be run in Supabase SQL editor.
    """

    def __init__(self, client: Optional[SupabaseClientWrapper] = None):
        self.client = client or SupabaseClientWrapper()

    def generate_sql_migration(self, structured_syllabus: Dict[str, Any], output_sql_path: str):
        """
        Generates deterministic SQL inserts for the entire syllabus hierarchy.
        """
        standard_num = structured_syllabus["standard"]
        subject_name = structured_syllabus["subject"]
        medium = structured_syllabus.get("medium", "English")

        # Deterministic UUIDs based on names
        std_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.standard.{standard_num}"))
        subj_code = f"STD{standard_num:02d}_{subject_name[:3].upper()}"
        subj_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.subject.{subj_code}"))

        lines = [
            f"-- ===================================================================",
            f"-- Aspirant Syllabus Hierarchy Seed: Standard {standard_num} {subject_name} ({medium})",
            f"-- ===================================================================",
            "BEGIN;",
            ""
        ]

        # 1. Standard
        lines.append(f"""
INSERT INTO standards (id, standard_number, name_en, name_ta)
VALUES ('{std_uuid}', {standard_num}, 'Standard {standard_num}', 'வகுப்பு {standard_num}')
ON CONFLICT (standard_number) DO UPDATE SET name_en = EXCLUDED.name_en;
""")

        # 2. Subject
        slug = f"standard-{standard_num}-{subject_name.lower().replace(' ', '-')}"
        lines.append(f"""
INSERT INTO subjects (id, standard_id, code, name_en, slug)
VALUES ('{subj_uuid}', '{std_uuid}', '{subj_code}', '{subject_name}', '{slug}')
ON CONFLICT (standard_id, code) DO UPDATE SET name_en = EXCLUDED.name_en;
""")

        # 3. Chapters, Units, Topics, Concepts
        for ch in structured_syllabus.get("chapters", []):
            ch_num = ch["chapter_number"]
            unit_title = ch.get("unit_title", f"Unit {ch_num}")
            unit_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.unit.{subj_code}.{ch_num}"))
            ch_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.chapter.{subj_code}.{ch_num}"))

            # Unit
            lines.append(f"""
INSERT INTO units (id, subject_id, unit_number, title_en, slug)
VALUES ('{unit_uuid}', '{subj_uuid}', {ch_num}, '{unit_title.replace("'", "''")}', 'unit-{ch_num}')
ON CONFLICT (subject_id, unit_number) DO UPDATE SET title_en = EXCLUDED.title_en;
""")

            # Chapter
            ch_title = ch.get("title", f"Chapter {ch_num}")
            p_start = ch.get("page_start", "NULL")
            p_end = ch.get("page_end", "NULL")
            lines.append(f"""
INSERT INTO chapters (id, unit_id, chapter_number, title_en, slug, page_start, page_end)
VALUES ('{ch_uuid}', '{unit_uuid}', {ch_num}, '{ch_title.replace("'", "''")}', 'chapter-{ch_num}', {p_start}, {p_end})
ON CONFLICT (unit_id, chapter_number) DO UPDATE SET title_en = EXCLUDED.title_en;
""")

            # Topics
            for t_idx, top in enumerate(ch.get("topics", [])):
                top_code = top.get("topic_code", f"{standard_num}_{ch_num}_{t_idx+1:02d}")
                top_name = top.get("name", f"Topic {t_idx+1}")
                top_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.topic.{subj_code}.{top_code}"))

                lines.append(f"""
INSERT INTO topics (id, chapter_id, topic_code, title_en, slug, sort_order)
VALUES ('{top_uuid}', '{ch_uuid}', '{top_code}', '{top_name.replace("'", "''")}', 'topic-{top_code}', {t_idx+1})
ON CONFLICT (id) DO NOTHING;
""")

                # Concepts
                for c_idx, concept in enumerate(top.get("concepts", [])):
                    c_title = concept.get("title", "Concept")
                    c_content = concept.get("content", "").replace("'", "''")
                    c_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.concept.{top_code}.{c_idx}"))

                    lines.append(f"""
INSERT INTO concepts (id, topic_id, title_en, summary_en, sort_order)
VALUES ('{c_uuid}', '{top_uuid}', '{c_title.replace("'", "''")}', '{c_content}', {c_idx+1})
ON CONFLICT (id) DO NOTHING;
""")

        lines.append("COMMIT;")

        os.makedirs(os.path.dirname(output_sql_path), exist_ok=True)
        with open(output_sql_path, "w", encoding="utf-8") as f:
            f.write("\n".join(lines))

        print(f"[SyllabusImporter] Generated SQL migration: {output_sql_path}")
