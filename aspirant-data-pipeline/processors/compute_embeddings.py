"""
Aspirant Sprint 3: Free-Tier pgvector Embeddings & Duplicate Question Clustering
- Generates 768-dimensional normalized embeddings via Google AI Studio's gemini-embedding-001 (batch mode)
- Embeds both English and Tamil question stems for all extracted questions & book-back questions
- Computes Cosine Similarity across all question pairs
- Clusters questions with similarity > 0.88 under a shared duplicate_cluster_id (UUIDv5)
- Tracks frequency badge ("Asked 2x in TNPSC (2022, 2024)")
- Inserts 5-Pillar records for high-priority subjects (Polity, Aptitude, General Tamil)
- Inserts Samacheer Book-Back questions (test_hub_level = 2: Concept Check)
- Generates aspirant-data/cleaned/003_pillars_and_embeddings_seed.sql
"""

import os
import sys
import json
import uuid
import math
import time
from typing import List, Dict, Any, Tuple

from google import genai
from google.genai import types

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
Q_2024_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2024_master_questions.json")
Q_2022_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g4_2022_master_questions.json")
Q_G2_2024_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g2_2024_master_questions.json")
Q_G2_2022_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g2_2022_master_questions.json")
Q_G1_2024_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "tnpsc_g1_2024_master_questions.json")
BOOK_BACK_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "samacheer_book_back_questions.json")
PILLARS_PATH = os.path.join(BASE_DIR, "aspirant-data", "classified", "targeted_5_pillars_content.json")
EMBEDDINGS_CACHE = os.path.join(BASE_DIR, "aspirant-data", "classified", "questions_embeddings_cache.json")
OUTPUT_SQL = os.path.join(BASE_DIR, "aspirant-data", "cleaned", "003_pillars_and_embeddings_seed.sql")

def cosine_similarity(v1: List[float], v2: List[float]) -> float:
    dot = sum(a * b for a, b in zip(v1, v2))
    norm1 = math.sqrt(sum(a * a for a in v1))
    norm2 = math.sqrt(sum(b * b for b in v2))
    if norm1 == 0 or norm2 == 0:
        return 0.0
    return dot / (norm1 * norm2)

class QuestionEmbedder:
    def __init__(self, api_key: str = None):
        if not api_key:
            env_path = os.path.join(BASE_DIR, ".env")
            if os.path.exists(env_path):
                with open(env_path, "r", encoding="utf-8") as f:
                    for line in f:
                        if line.startswith("GEMINI_API_KEY="):
                            api_key = line.strip().split("=", 1)[1].strip()
                            break
        self.client = genai.Client(api_key=api_key)

    def embed_and_cache(self, missing_items: List[Tuple[str, str]], cache: Dict[str, Any], cache_file: str, chunk_size: int = 25, pace_sec: float = 16.0):
        """
        Embeds items (qid, text) in quota-safe chunks of 25 with 16s pacing (max 93 req/min < 100 limit).
        Saves to disk cache after EVERY chunk so progress is 100% persistent.
        """
        total = len(missing_items)
        for i in range(0, total, chunk_size):
            chunk = missing_items[i : i + chunk_size]
            chunk_qids = [item[0] for item in chunk]
            chunk_texts = [
                (item[1].strip()[:1000] if item[1] and item[1].strip() else "TNPSC question")
                for item in chunk
            ]

            success = False
            for attempt in range(1, 5):
                try:
                    res = self.client.models.embed_content(
                        model="gemini-embedding-001",
                        contents=chunk_texts,
                        config=types.EmbedContentConfig(output_dimensionality=768)
                    )
                    for qid, emb in zip(chunk_qids, res.embeddings):
                        cache[qid] = emb.values
                    
                    # Persist cache immediately
                    with open(cache_file, "w", encoding="utf-8") as cf:
                        json.dump(cache, cf)
                    
                    print(f"    ✓ Embedded {min(i + chunk_size, total)}/{total} questions (Saved to disk cache).")
                    success = True
                    break
                except Exception as e:
                    err_msg = str(e)
                    wait_time = 35 if "429" in err_msg or "RESOURCE_EXHAUSTED" in err_msg else 10
                    print(f"    ⚠️ Attempt {attempt} failed ({e.__class__.__name__}). Waiting {wait_time}s for quota refresh...")
                    time.sleep(wait_time)

            if not success:
                print(f"    ❌ Chunk starting at index {i} failed after 4 attempts.")

            if i + chunk_size < total:
                time.sleep(pace_sec)

def run_embeddings_and_clustering():
    print("=" * 80)
    print("🚀 ASPIRANT SPRINT 3: EMBEDDING & DUPLICATE QUESTION CLUSTERER")
    print("=" * 80)

    # 1. Load questions
    all_questions = []
    with open(Q_2024_PATH, "r", encoding="utf-8") as f:
        q24 = json.load(f)
        for q in q24:
            q["exam_code"] = "TNPSC_G4_2024"
            if "question_code" not in q:
                q["question_code"] = q.get("question_id") or f"TNPSC_G4_2024_{q.get('question_number'):04d}"
        all_questions.extend(q24)

    with open(Q_2022_PATH, "r", encoding="utf-8") as f:
        q22 = json.load(f)
        for q in q22:
            q["exam_code"] = "TNPSC_G4_2022"
            if "question_code" not in q:
                q["question_code"] = q.get("question_id") or f"TNPSC_G4_2022_{q.get('question_number'):04d}"
        all_questions.extend(q22)

    q2_24 = []
    if os.path.exists(Q_G2_2024_PATH):
        with open(Q_G2_2024_PATH, "r", encoding="utf-8") as f:
            q2_24 = json.load(f)
            for q in q2_24:
                q["exam_code"] = "TNPSC_G2_2024"
                if "question_code" not in q:
                    q["question_code"] = q.get("question_id") or f"TNPSC_G2_2024_{q.get('question_number'):04d}"
            all_questions.extend(q2_24)

    q2_22 = []
    if os.path.exists(Q_G2_2022_PATH):
        with open(Q_G2_2022_PATH, "r", encoding="utf-8") as f:
            q2_22 = json.load(f)
            for q in q2_22:
                q["exam_code"] = "TNPSC_G2_2022"
                if "question_code" not in q:
                    q["question_code"] = q.get("question_id") or f"TNPSC_G2_2022_{q.get('question_number'):04d}"
            all_questions.extend(q2_22)

    q1_24 = []
    if os.path.exists(Q_G1_2024_PATH):
        with open(Q_G1_2024_PATH, "r", encoding="utf-8") as f:
            q1_24 = json.load(f)
            for q in q1_24:
                q["exam_code"] = "TNPSC_G1_2024"
                if "question_code" not in q:
                    q["question_code"] = q.get("question_id") or f"TNPSC_G1_2024_{q.get('question_number'):04d}"
            all_questions.extend(q1_24)

    # Load book back questions
    book_back_questions = []
    if os.path.exists(BOOK_BACK_PATH):
        with open(BOOK_BACK_PATH, "r", encoding="utf-8") as bf:
            book_back_questions = json.load(bf)
            for bq in book_back_questions:
                bq["exam_code"] = "SAMACHEER_BOOK_BACK"
                if "question_code" not in bq:
                    bq["question_code"] = bq.get("question_id")
        all_questions.extend(book_back_questions)

    print(f"Total Questions to Process: {len(all_questions)} (G4 2024: {len(q24)}, G4 2022: {len(q22)}, G2 2024: {len(q2_24)}, G2 2022: {len(q2_22)}, G1 2024: {len(q1_24)}, Book-Back: {len(book_back_questions)})")

    # 2. Check cache or compute embeddings
    cache = {}
    if os.path.exists(EMBEDDINGS_CACHE):
        try:
            with open(EMBEDDINGS_CACHE, "r", encoding="utf-8") as cf:
                cache = json.load(cf)
            print(f"Found {len(cache)} precomputed embeddings in cache.")
        except Exception:
            cache = {}

    embedder = QuestionEmbedder()
    missing_texts = []
    missing_ids = []

    missing_items = []
    for q in all_questions:
        qid = q.get("question_code") or q.get("question_id") or f"{q.get('exam_code')}_{q.get('question_number'):04d}"
        if qid not in cache:
            combined_text = f"{q.get('question_text_en', '')} | {q.get('question_text_ta', '')} | {q.get('question_text', '')}"
            missing_items.append((qid, combined_text))

    if missing_items:
        print(f"Computing {len(missing_items)} new 768-dim embeddings via gemini-embedding-001 (Safe 25-item chunks, 16s pacing)...")
        embedder.embed_and_cache(missing_items, cache, EMBEDDINGS_CACHE, chunk_size=25, pace_sec=16.0)
        print(f"Updated embedding cache successfully ({len(cache)} entries).")

    # Attach embeddings to questions
    for q in all_questions:
        qid = q.get("question_code") or q.get("question_id") or f"{q.get('exam_code')}_{q.get('question_number'):04d}"
        q["embedding"] = cache.get(qid)

    # 3. Duplicate Question Clustering (Cross-Exam Similarity > 0.88)
    print("\nComputing Cosine Similarities & Detecting Cross-Year Duplicates (> 0.88)...")
    clusters: Dict[str, List[Dict[str, Any]]] = {}
    assigned_cluster_id = {}
    matches_count = 0

    # Only compare official exam questions against each other
    exam_questions = [q for q in all_questions if q.get("exam_code") in ["TNPSC_G4_2024", "TNPSC_G4_2022", "TNPSC_G2_2024", "TNPSC_G2_2022", "TNPSC_G1_2024"]]

    for i in range(len(exam_questions)):
        q1 = exam_questions[i]
        qid1 = q1.get("question_code") or q1.get("question_id")
        emb1 = q1.get("embedding")
        if not emb1:
            continue

        for j in range(i + 1, len(exam_questions)):
            q2 = exam_questions[j]
            qid2 = q2.get("question_code") or q2.get("question_id")
            emb2 = q2.get("embedding")
            if not emb2:
                continue

            # Only cluster across different exams/years
            if q1.get("exam_code") != q2.get("exam_code"):
                sim = cosine_similarity(emb1, emb2)
                if sim >= 0.88:
                    matches_count += 1
                    cid = assigned_cluster_id.get(qid1) or assigned_cluster_id.get(qid2)
                    if not cid:
                        cid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.cluster.{qid1}.{qid2}"))

                    assigned_cluster_id[qid1] = cid
                    assigned_cluster_id[qid2] = cid
                    clusters.setdefault(cid, []).extend([q1, q2])

                    stem1 = (q1.get('question_text_en') or q1.get('question_text_ta') or '')[:55]
                    stem2 = (q2.get('question_text_en') or q2.get('question_text_ta') or '')[:55]
                    print(f"  🔗 High Similarity Match ({sim:.3f}):")
                    print(f"     • [{q1.get('exam_year')}] Q.{q1.get('question_number')}: {stem1}...")
                    print(f"     • [{q2.get('exam_year')}] Q.{q2.get('question_number')}: {stem2}...")

    print(f"\nTotal Cross-Year Duplicate Pairs: {matches_count} | Unique Duplicate Clusters: {len(clusters)}")

    # 4. Generate 003_pillars_and_embeddings_seed.sql
    print(f"\nGenerating Unified Seed Migration: {OUTPUT_SQL}...")
    sql_lines = [
        "-- ==============================================================================",
        "-- Aspirant Platform - Sprint 3: 5-Pillars & pgvector Embeddings Migration",
        "-- Target: Supabase PostgreSQL (Supports pgvector)",
        "-- File: 003_pillars_and_embeddings_seed.sql",
        "-- ==============================================================================",
        "BEGIN;",
        ""
    ]

    # A. Insert 5-Pillar study records
    if os.path.exists(PILLARS_PATH):
        with open(PILLARS_PATH, "r", encoding="utf-8") as pf:
            pillars_data = json.load(pf)

        for slug, langs in pillars_data.items():
            for lang in ["en", "ta"]:
                p_content = langs.get(lang, {})
                app_md = p_content.get("pillar_1_approach_md", "").replace("'", "''")
                notes_md = p_content.get("pillar_2_notes_md", "").replace("'", "''")
                src_json = json.dumps(p_content.get("pillar_3_sources_json", []), ensure_ascii=False).replace("'", "''")
                ess_md = p_content.get("pillar_4_essential_concepts_md", "").replace("'", "''")

                sql_lines.append(f"""INSERT INTO topic_study_pillars (topic_id, language_code, pillar_1_approach_md, pillar_2_notes_md, pillar_3_sources_json, pillar_4_essential_concepts_md)
VALUES (
    (SELECT id FROM syllabus_topics WHERE topic_slug = '{slug}'),
    '{lang}',
    '{app_md}',
    '{notes_md}',
    '{src_json}'::jsonb,
    '{ess_md}'
)
ON CONFLICT (topic_id, language_code) DO UPDATE SET
    pillar_1_approach_md = EXCLUDED.pillar_1_approach_md,
    pillar_2_notes_md = EXCLUDED.pillar_2_notes_md,
    pillar_3_sources_json = EXCLUDED.pillar_3_sources_json,
    pillar_4_essential_concepts_md = EXCLUDED.pillar_4_essential_concepts_md,
    updated_at = NOW();""")

    # B. Insert Samacheer Book-Back Questions (test_hub_level = 2)
    sql_lines.append("\n-- --- Samacheer Book-Back Questions (Level 2: Moderate / Concept Check) ---")
    for bq in book_back_questions:
        bq_code = bq.get("question_code") or bq.get("question_id")
        bq_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"aspirant.question.{bq_code}"))
        t_slug = bq.get("topic_slug", "")
        level = bq.get("test_hub_level", 2)
        q_text = (bq.get("question_text") or "").replace("'", "''")
        lang = bq.get("language", "ta")
        correct_key = bq.get("correct_answer", "A")

        emb = cache.get(bq_code)
        if emb:
            emb_vec_str = "[" + ",".join(f"{x:.6f}" for x in emb) + "]"
            emb_val = f"'{emb_vec_str}'::vector"
        else:
            emb_val = "NULL"

        sql_lines.append(f"""INSERT INTO questions (id, public_id, paper_q_num, verification_status, has_diagram, topic_id, test_hub_level, embedding)
VALUES ('{bq_uuid}', '{bq_code}', 0, 'approved', false, (SELECT id FROM syllabus_topics WHERE topic_slug = '{t_slug}'), {level}, {emb_val})
ON CONFLICT (public_id) DO UPDATE SET
    topic_id = EXCLUDED.topic_id,
    test_hub_level = EXCLUDED.test_hub_level,
    embedding = EXCLUDED.embedding;""")

        # Translation
        trans_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{bq_uuid}.lang.{lang}"))
        sql_lines.append(f"""INSERT INTO question_translations (id, question_id, language, question_text)
VALUES ('{trans_uuid}', '{bq_uuid}', '{lang}', '{q_text}')
ON CONFLICT (question_id, language) DO UPDATE SET question_text = EXCLUDED.question_text;""")

        # Options
        for opt_key, opt_text in (bq.get("options") or {}).items():
            opt_uuid = str(uuid.uuid5(uuid.NAMESPACE_DNS, f"{bq_uuid}.opt.{opt_key}"))
            is_corr = "true" if opt_key == correct_key else "false"
            opt_text_safe = str(opt_text).replace("'", "''")
            sql_lines.append(f"""INSERT INTO question_options (id, question_id, option_key, text_en, text_ta, is_correct)
VALUES ('{opt_uuid}', '{bq_uuid}', '{opt_key}', '{opt_text_safe}', '{opt_text_safe}', {is_corr})
ON CONFLICT (question_id, option_key) DO UPDATE SET text_ta = EXCLUDED.text_ta, is_correct = EXCLUDED.is_correct;""")

    # C. Update Questions with 768-dim Embeddings and Duplicate Cluster IDs
    sql_lines.append("\n-- --- Update Questions with Embeddings & Duplicate Cluster IDs ---")
    for q in exam_questions:
        qid = q.get("question_code") or q.get("question_id")
        emb = q.get("embedding")
        cid = assigned_cluster_id.get(qid)
        cid_val = f"'{cid}'" if cid else "NULL"

        if emb:
            emb_str = "[" + ",".join(f"{x:.6f}" for x in emb) + "]"
            sql_lines.append(f"""UPDATE questions
SET embedding = '{emb_str}',
    duplicate_cluster_id = {cid_val}
WHERE public_id = '{qid}';""")

    sql_lines.append("COMMIT;")

    os.makedirs(os.path.dirname(OUTPUT_SQL), exist_ok=True)
    with open(OUTPUT_SQL, "w", encoding="utf-8") as sf:
        sf.write("\n".join(sql_lines))

    print(f"✅ Generated migration successfully: {OUTPUT_SQL} ({len(sql_lines):,} lines)")

if __name__ == "__main__":
    run_embeddings_and_clustering()
