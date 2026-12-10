import os
import json
import uuid
from typing import List, Dict, Any, Optional
from database.supabase_client import SupabaseClientWrapper

class QuestionImporter:
    """
    Imports extracted, classified questions, multilingual translations, options,
    official answers, and many-to-many topic mappings into Supabase.
    Generates deterministic SQL migrations and handles direct API execution.
    """

    def __init__(self, client: Optional[SupabaseClientWrapper] = None):
        self.client = client or SupabaseClientWrapper()

    def generate_sql_migration(self, questions: List[Dict[str, Any]], output_sql_path: str):
        """
        Creates ready-to-run PostgreSQL statements conforming to schema.sql.
        """
        lines = [
            "-- ===================================================================",
            f"-- Aspirant Question Bank Batch: {len(questions)} Questions",
            "-- ===================================================================",
            "BEGIN;",
            ""
        ]

        for q in questions:
            q_code = q.get("question_code") or q.get("question_id") or f"Q_{uuid.uuid4().hex[:8]}"
            q_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.question.{q_code}"))
            q_num = q.get("question_number", 1)
            status = q.get("verification_status", "pending_review")
            has_diag = "true" if q.get("has_diagram") else "false"

            # 1. Base Question record
            topic_slug = q.get("topic_slug", "")
            topic_uuid_clause = f"(SELECT id FROM syllabus_topics WHERE topic_slug = '{topic_slug}')" if topic_slug else "NULL"
            test_level = q.get("test_hub_level", 1)
            traps_json = json.dumps(q.get("mistake_traps_json", {}), ensure_ascii=False).replace("'", "''")

            lines.append(f"""
INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, mistake_traps_json)
VALUES ('{q_uuid}', '{q_code}', {q_num}, '{status}', {has_diag}, {topic_uuid_clause}, {test_level}, '{traps_json}'::jsonb)
ON CONFLICT (public_id) DO UPDATE SET
    verification_status = EXCLUDED.verification_status,
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    mistake_traps_json = EXCLUDED.mistake_traps_json;
""")

            # 2. Multilingual Translations
            en_text = q.get("question_text_en", "").replace("'", "''")
            if en_text:
                en_trans_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{q_uuid}.lang.en"))
                lines.append(f"""
INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('{en_trans_uuid}', '{q_uuid}', 'en', '{en_text}')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;
""")

            ta_text = q.get("question_text_ta")
            if ta_text:
                ta_text_safe = ta_text.replace("'", "''")
                ta_trans_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{q_uuid}.lang.ta"))
                lines.append(f"""
INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('{ta_trans_uuid}', '{q_uuid}', 'ta', '{ta_text_safe}')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;
""")

            # 3. Options (A, B, C, D, E)
            # Handle both options dict format {"A": {"text_ta": "...", "text_en": "..."}} and legacy options_en/options_ta
            opts_unified = q.get("options", {})
            correct_opt = q.get("correct_answer")

            if opts_unified:
                for opt_key, opt_val in opts_unified.items():
                    opt_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{q_uuid}.opt.{opt_key}"))
                    if isinstance(opt_val, dict):
                        opt_en = opt_val.get("text_en") or opt_val.get("text_ta") or ""
                        opt_ta = opt_val.get("text_ta") or ""
                    else:
                        opt_en = str(opt_val)
                        opt_ta = str(opt_val)

                    opt_en_safe = opt_en.replace("'", "''")
                    opt_ta_safe = opt_ta.replace("'", "''")
                    is_correct = "true" if opt_key == correct_opt else "false"

                    lines.append(f"""
INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('{opt_uuid}', '{q_uuid}', '{opt_key}', '{opt_en_safe}', '{opt_ta_safe}', {is_correct})
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;
""")
            else:
                options_en = q.get("options_en", {})
                options_ta = q.get("options_ta", {})
                for opt_key, opt_text in options_en.items():
                    opt_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{q_uuid}.opt.{opt_key}"))
                    opt_en_safe = opt_text.replace("'", "''")
                    opt_ta_safe = (options_ta.get(opt_key) or "").replace("'", "''")
                    is_correct = "true" if opt_key == correct_opt else "false"

                    lines.append(f"""
INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('{opt_uuid}', '{q_uuid}', '{opt_key}', '{opt_en_safe}', '{opt_ta_safe}', {is_correct})
ON CONFLICT (question_id, option_key) DO UPDATE SET text_en = EXCLUDED.text_en, is_correct = EXCLUDED.is_correct;
""")

            # 4. Question Answers & Explanations
            if correct_opt:
                ans_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{q_uuid}.answer"))
                sugg = q.get("suggested_classification", {})
                std = q.get("standard") or sugg.get("standard") or 10
                subj = q.get("subject") or sugg.get("subject") or "General Studies"
                chap = q.get("chapter") or sugg.get("chapter") or "General Studies"
                top = q.get("topic") or sugg.get("topic") or "General Studies"
                tb_ref = f"Standard {std} {subj}, {chap}, Topic: {top}"
                exp_en = (q.get("explanation_en") or "").replace("'", "''")
                exp_ta = (q.get("explanation_ta") or "").replace("'", "''")
                lines.append(f"""
INSERT INTO question_answers (id, question_id, correct_option, explanation_en, explanation_ta, textbook_reference, is_verified)
VALUES ('{ans_uuid}', '{q_uuid}', '{correct_opt}', '{exp_en}', '{exp_ta}', '{tb_ref.replace("'", "''")}', true)
ON CONFLICT (question_id) DO UPDATE SET
    correct_option = EXCLUDED.correct_option,
    explanation_en = EXCLUDED.explanation_en,
    explanation_ta = EXCLUDED.explanation_ta,
    is_verified = true;
""")

            # 5. Question to Topic Mapping (Many-to-Many)
            topic_name = q.get("topic")
            if topic_name:
                lines.append(f"""
INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '{q_uuid}', id, true, 1.0
FROM topics WHERE title_en = '{topic_name.replace("'", "''")}' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;
""")
            candidates = q.get("candidate_topics", [])
            for c_idx, cand in enumerate(candidates):
                topic_title = cand.get("topic", "")
                relevance = cand.get("score", 1.0)
                is_primary = "true" if c_idx == 0 else "false"
                # Map using topic title lookup
                lines.append(f"""
INSERT INTO question_topic_mapping (question_id, topic_id, is_primary, relevance_score)
SELECT '{q_uuid}', id, {is_primary}, {relevance}
FROM topics WHERE title_en = '{topic_title.replace("'", "''")}' LIMIT 1
ON CONFLICT (question_id, topic_id) DO NOTHING;
""")

        lines.append("COMMIT;")

        os.makedirs(os.path.dirname(output_sql_path), exist_ok=True)
        with open(output_sql_path, "w", encoding="utf-8") as f:
            f.write("\n".join(lines))

        print(f"[QuestionImporter] Generated SQL migration: {output_sql_path}")

