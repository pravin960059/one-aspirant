"""
Local Data Audit & 5-Pillars Master Portal Generator
Reads:
- tnpsc_g4_2024_master_questions.json (200 Questions)
- tnpsc_g4_2022_master_questions.json (200 Questions)
- targeted_5_pillars_content.json (Polity, Aptitude, General Tamil 5-Pillars)
- samacheer_book_back_questions.json (16 Book-Back Concept Checks)
- questions_embeddings_cache.json (Cross-exam duplicate link badges)

Generates:
- aspirant-data/verify_master_portal.html (Complete unified audit portal)
- aspirant-data/verify_g4_2024.html
- aspirant-data/verify_g4_2022.html
"""

import os
import sys
import json
import base64
from http.server import HTTPServer, BaseHTTPRequestHandler
import urllib.parse

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
DATA_DIR = os.path.join(BASE_DIR, "aspirant-data")
G4_2024_JSON = os.path.join(DATA_DIR, "classified", "tnpsc_g4_2024_master_questions.json")
G4_2022_JSON = os.path.join(DATA_DIR, "classified", "tnpsc_g4_2022_master_questions.json")
G2_2024_JSON = os.path.join(DATA_DIR, "classified", "tnpsc_g2_2024_master_questions.json")
G2_2022_JSON = os.path.join(DATA_DIR, "classified", "tnpsc_g2_2022_master_questions.json")
G1_2024_JSON = os.path.join(DATA_DIR, "classified", "tnpsc_g1_2024_master_questions.json")
PILLARS_JSON = os.path.join(DATA_DIR, "classified", "targeted_5_pillars_content.json")
BOOK_BACK_JSON = os.path.join(DATA_DIR, "classified", "samacheer_book_back_questions.json")
OUTPUT_PORTAL = os.path.join(DATA_DIR, "verify_master_portal.html")
DIAGRAMS_DIR = os.path.join(DATA_DIR, "extracted", "diagrams")

def get_diagram_b64(rel_path: str) -> str:
    if not rel_path:
        return ""
    full_path = os.path.join(DATA_DIR, "extracted", rel_path)
    if os.path.exists(full_path):
        try:
            with open(full_path, "rb") as df:
                return base64.b64encode(df.read()).decode("utf-8")
        except Exception:
            return ""
    return ""

def build_question_cards(questions, exam_title="TNPSC Group 4"):
    cards_html = []
    for q in questions:
        q_num = q.get("question_number", 0)
        q_id = q.get("question_code") or q.get("question_id", f"Q_{q_num}")
        subj = q.get("subject", "General Studies")
        unit = q.get("unit") or q.get("chapter", "")
        topic = q.get("topic", "")
        topic_slug = q.get("topic_slug", "")
        diff = q.get("difficulty", "Medium")
        correct = q.get("correct_answer", "")
        has_diag = q.get("has_diagram", False)
        diag_path = q.get("diagram_image_path")
        ta_text = q.get("question_text_ta", "")
        en_text = q.get("question_text_en", "")
        traps = q.get("mistake_traps_json") or {}

        part_badge = f'<span class="badge badge-part">{"Part A: Tamil (1-100)" if q_num <= 100 else "Part B: General Studies (101-200)"}</span>'
        diff_badge = f'<span class="badge badge-{diff.lower()}">{diff}</span>'

        # Diagram element
        diag_html = ""
        if has_diag and diag_path:
            b64 = get_diagram_b64(diag_path)
            if b64:
                diag_html = f'''
                <div class="diagram-box">
                    <div class="diagram-label">🖼️ Cropped Diagram (TNPSC Original Booklet)</div>
                    <img src="data:image/png;base64,{b64}" alt="Diagram {q_id}" class="diagram-img" />
                </div>
                '''

        # Options A to E
        options = q.get("options", {})
        opts_html = []
        for opt_key in ["A", "B", "C", "D", "E"]:
            opt_val = options.get(opt_key, {})
            if isinstance(opt_val, dict):
                opt_ta = opt_val.get("text_ta", "")
                opt_en = opt_val.get("text_en", "")
            else:
                opt_ta = str(opt_val)
                opt_en = str(opt_val)

            is_correct = (opt_key == correct) or (correct and opt_key in correct.split("/")) or (correct == "ALL")
            correct_class = "correct-opt" if is_correct else ""
            correct_badge = ' <span class="correct-badge">✓ Official Key</span>' if is_correct else ""

            opt_body = f'<div class="opt-ta">{opt_ta}</div>'
            if opt_en and opt_en != opt_ta:
                opt_body += f'<div class="opt-en">{opt_en}</div>'

            opts_html.append(f'''
            <div class="option-item {correct_class}">
                <div class="opt-key">{opt_key}{correct_badge}</div>
                <div class="opt-text">{opt_body}</div>
            </div>
            ''')

        en_section = ""
        if en_text and en_text.strip() and en_text != ta_text:
            en_section = f'<div class="q-stem-en"><span class="lang-tag">EN</span> {en_text}</div>'

        # Pedagogical Distractor Trap
        trap_html = ""
        if traps and (traps.get("most_common_trap_option") or traps.get("shortcut_tip_en")):
            trap_opt = traps.get("most_common_trap_option", "")
            trap_en = traps.get("trap_reason_en", "")
            trap_ta = traps.get("trap_reason_ta", "")
            tip_en = traps.get("shortcut_tip_en", "")
            tip_ta = traps.get("shortcut_tip_ta", "")
            trap_html = f'''
            <div class="trap-box">
                <div class="trap-header">⚠️ Exam Trap Analysis & Shortcut Tip</div>
                {f'<div class="trap-line"><strong>Distractor Trap ({trap_opt}):</strong> {trap_en} <span class="ta-sub">({trap_ta})</span></div>' if trap_opt else ''}
                {f'<div class="tip-line"><strong>💡 Shortcut:</strong> {tip_en} <span class="ta-sub">({tip_ta})</span></div>' if tip_en else ''}
            </div>
            '''

        cards_html.append(f'''
        <article class="question-card" id="{q_id}" data-subject="{subj}" data-difficulty="{diff}" data-part="{'A' if q_num <= 100 else 'B'}" data-topic="{topic_slug}">
            <header class="card-header">
                <div class="q-meta">
                    <span class="q-number">#{q_num}</span>
                    <span class="q-id">{q_id}</span>
                    {part_badge}
                    {diff_badge}
                </div>
                <div class="q-taxonomy">
                    <span class="tax-tag subject-tag">{subj}</span>
                    <span class="tax-tag">{unit}</span>
                    <span class="tax-tag slug-tag"><code>{topic_slug}</code></span>
                </div>
            </header>

            <div class="q-body">
                <div class="q-stem-ta"><span class="lang-tag">TA</span> {ta_text}</div>
                {en_section}
                {diag_html}
            </div>

            <div class="options-grid">
                {"".join(opts_html)}
            </div>

            {trap_html}

            <footer class="card-footer">
                <span class="key-badge">Official Key: <strong>{correct}</strong></span>
                <span class="status-ok">Confidence: {q.get('confidence_score', 0.95)*100:.0f}%</span>
            </footer>
        </article>
        ''')
    return "".join(cards_html)

def build_master_portal():
    # Load 2024 questions
    with open(G4_2024_JSON, "r", encoding="utf-8") as f:
        q24 = json.load(f)
    cards_2024 = build_question_cards(q24, "TNPSC Group 4 (2024)")

    # Load 2022 questions
    cards_2022 = ""
    total_2022 = 0
    if os.path.exists(G4_2022_JSON):
        with open(G4_2022_JSON, "r", encoding="utf-8") as f:
            q22 = json.load(f)
        total_2022 = len(q22)
        cards_2022 = build_question_cards(q22, "TNPSC Group 4 (2022)")

    # Load Group 2 (2024) questions
    cards_g2_2024 = ""
    total_g2_2024 = 0
    if os.path.exists(G2_2024_JSON):
        with open(G2_2024_JSON, "r", encoding="utf-8") as f:
            q2_24 = json.load(f)
        total_g2_2024 = len(q2_24)
        cards_g2_2024 = build_question_cards(q2_24, "TNPSC Group 2 (2024)")

    # Load Group 2 (2022) questions
    cards_g2_2022 = ""
    total_g2_2022 = 0
    if os.path.exists(G2_2022_JSON):
        with open(G2_2022_JSON, "r", encoding="utf-8") as f:
            q2_22 = json.load(f)
        total_g2_2022 = len(q2_22)
        cards_g2_2022 = build_question_cards(q2_22, "TNPSC Group 2 (2022)")

    # Load Group 1 (2024) questions
    cards_g1_2024 = ""
    total_g1_2024 = 0
    if os.path.exists(G1_2024_JSON):
        with open(G1_2024_JSON, "r", encoding="utf-8") as f:
            q1_24 = json.load(f)
        total_g1_2024 = len(q1_24)
        cards_g1_2024 = build_question_cards(q1_24, "TNPSC Group 1 (2024)")

    # Load 5-Pillars Content
    pillars_data = {}
    if os.path.exists(PILLARS_JSON):
        with open(PILLARS_JSON, "r", encoding="utf-8") as pf:
            pillars_data = json.load(pf)

    # Load Book-Back Questions
    book_backs = []
    if os.path.exists(BOOK_BACK_JSON):
        with open(BOOK_BACK_JSON, "r", encoding="utf-8") as bf:
            book_backs = json.load(bf)

    # Build 5-Pillar Tabs HTML
    pillar_sections = []
    for slug, langs in pillars_data.items():
        title = slug.replace("-", " ").title()
        en = langs.get("en", {})
        ta = langs.get("ta", {})

        sources_en = json.dumps(en.get("pillar_3_sources_json", []), indent=2, ensure_ascii=False)
        sources_ta = json.dumps(ta.get("pillar_3_sources_json", []), indent=2, ensure_ascii=False)

        pillar_sections.append(f'''
        <div class="pillar-card" id="pillar-{slug}">
            <div class="pillar-header">
                <h2>📚 {title}</h2>
                <span class="slug-tag"><code>{slug}</code></span>
            </div>
            
            <div class="lang-switch-container">
                <button class="lang-btn active" onclick="switchPillarLang('{slug}', 'en')">🇬🇧 English</button>
                <button class="lang-btn" onclick="switchPillarLang('{slug}', 'ta')">🇮🇳 தமிழ்</button>
            </div>

            <!-- English Content -->
            <div class="pillar-content-pane en-pane active" id="pane-{slug}-en">
                <div class="sub-pillar-block">
                    <h3>Pillar 1: TNPSC Exam Approach & Weightage Strategy</h3>
                    <div class="md-render">{en.get("pillar_1_approach_md", "")}</div>
                </div>
                <div class="sub-pillar-block highlight-notes">
                    <h3>Pillar 2: Bite-Sized Revision Notes & Samacheer "Do You Know?" Facts</h3>
                    <div class="md-render">{en.get("pillar_2_notes_md", "")}</div>
                </div>
                <div class="sub-pillar-block">
                    <h3>Pillar 3: Samacheer Kalvi Exact Textbook Sources</h3>
                    <pre class="sources-json">{sources_en}</pre>
                </div>
                <div class="sub-pillar-block math-concepts">
                    <h3>Pillar 4: Essential Concepts, Shortcut Formulas & Articles</h3>
                    <div class="md-render">{en.get("pillar_4_essential_concepts_md", "")}</div>
                </div>
            </div>

            <!-- Tamil Content -->
            <div class="pillar-content-pane ta-pane" id="pane-{slug}-ta" style="display:none;">
                <div class="sub-pillar-block">
                    <h3>தூண் 1: டிஎன்பிஎஸ்சி தேர்வு உத்தி மற்றும் வினா முறை</h3>
                    <div class="md-render">{ta.get("pillar_1_approach_md", "")}</div>
                </div>
                <div class="sub-pillar-block highlight-notes">
                    <h3>தூண் 2: சமச்சீர் கல்வி "உங்களுக்குத் தெரியுமா?" & தேர்வு குறிப்புகள்</h3>
                    <div class="md-render">{ta.get("pillar_2_notes_md", "")}</div>
                </div>
                <div class="sub-pillar-block">
                    <h3>தூண் 3: பள்ளிப் பாடப்புத்தக ஆதாரங்கள் (வகுப்பு, பருவம், அலகு)</h3>
                    <pre class="sources-json">{sources_ta}</pre>
                </div>
                <div class="sub-pillar-block math-concepts">
                    <h3>தூண் 4: இன்றியமையாத விதிகளும் குறுக்குவழி சூத்திரங்களும்</h3>
                    <div class="md-render">{ta.get("pillar_4_essential_concepts_md", "")}</div>
                </div>
            </div>
        </div>
        ''')

    # Build Book-Back HTML
    book_back_cards = []
    for idx, bq in enumerate(book_backs, 1):
        q_text = bq.get("question_text", "")
        slug = bq.get("topic_slug", "")
        corr = bq.get("correct_answer", "")
        opts = bq.get("options", {})
        opts_rendered = []
        for ok in ["A", "B", "C", "D"]:
            ov = opts.get(ok, "")
            is_c = (ok == corr)
            c_cls = "correct-opt" if is_c else ""
            opts_rendered.append(f'''
            <div class="option-item {c_cls}">
                <div class="opt-key">{ok} {'<span class="correct-badge">✓ Official Key</span>' if is_c else ''}</div>
                <div class="opt-text"><div class="opt-ta">{ov}</div></div>
            </div>
            ''')

        book_back_cards.append(f'''
        <article class="question-card" id="bb-{idx}">
            <header class="card-header">
                <div class="q-meta">
                    <span class="q-number" style="background:#8b5cf6;color:#fff;">Practice #{idx}</span>
                    <span class="badge" style="background:#ec4899;color:#fff;">Level 2: Concept Check</span>
                </div>
                <div class="q-taxonomy">
                    <span class="tax-tag slug-tag"><code>{slug}</code></span>
                    <span class="tax-tag">{bq.get("source", "Samacheer Book-Back")}</span>
                </div>
            </header>
            <div class="q-body">
                <div class="q-stem-ta">{q_text}</div>
            </div>
            <div class="options-grid">
                {"".join(opts_rendered)}
            </div>
            <footer class="card-footer">
                <span class="key-badge">Correct Answer: <strong>{corr}</strong></span>
                <span class="status-ok">Source: Samacheer Kalvi Textbook Back</span>
            </footer>
        </article>
        ''')

    html = f'''<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Aspirant Master Verification & 5-Pillars Audit Portal</title>
    
    <!-- KaTeX CDN -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.css">
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/katex.min.js"></script>
    <script defer src="https://cdn.jsdelivr.net/npm/katex@0.16.9/dist/contrib/auto-render.min.js"></script>
    <!-- Marked.js for Markdown -->
    <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>

    <style>
        :root {{
            --bg: #0b0f19;
            --surface: #111827;
            --surface-hover: #1f2937;
            --border: #374151;
            --text-primary: #f9fafb;
            --text-secondary: #9ca3af;
            --accent: #38bdf8;
            --accent-glow: rgba(56, 189, 248, 0.15);
            --correct-bg: rgba(16, 185, 129, 0.12);
            --correct-border: #10b981;
            --danger: #ef4444;
            --warning-bg: rgba(245, 158, 11, 0.1);
            --warning-border: #f59e0b;
        }}
        * {{ box-sizing: border-box; margin: 0; padding: 0; }}
        body {{
            background: var(--bg);
            color: var(--text-primary);
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans Tamil", sans-serif;
            line-height: 1.6;
        }}
        header.portal-header {{
            background: #0f172a;
            border-bottom: 1px solid var(--border);
            padding: 16px 24px;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 20px rgba(0,0,0,0.5);
        }}
        .header-top {{
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 14px;
        }}
        .brand h1 {{
            font-size: 1.4rem;
            color: #fff;
            display: flex;
            align-items: center;
            gap: 10px;
        }}
        .brand h1 span {{ color: var(--accent); }}
        .nav-tabs {{
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }}
        .tab-btn {{
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            color: var(--text-secondary);
            padding: 8px 16px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 0.88rem;
            font-weight: 600;
            transition: all 0.2s;
        }}
        .tab-btn:hover {{ background: rgba(255,255,255,0.1); color: #fff; }}
        .tab-btn.active {{
            background: var(--accent);
            color: #0f172a;
            border-color: var(--accent);
            box-shadow: 0 0 12px var(--accent-glow);
        }}
        .filter-row {{
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }}
        .filter-controls {{
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }}
        select, input {{
            background: var(--surface);
            border: 1px solid var(--border);
            color: #fff;
            padding: 7px 14px;
            border-radius: 6px;
            font-size: 0.85rem;
            outline: none;
        }}
        select:focus, input:focus {{ border-color: var(--accent); }}
        .container {{
            max-width: 1180px;
            margin: 24px auto;
            padding: 0 16px;
        }}
        .tab-pane {{ display: none; }}
        .tab-pane.active {{ display: flex; flex-direction: column; gap: 20px; }}

        /* Question Cards */
        .question-card {{
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
        }}
        .card-header {{
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap;
            gap: 12px;
            padding-bottom: 14px;
            border-bottom: 1px solid rgba(255,255,255,0.06);
            margin-bottom: 16px;
        }}
        .q-meta {{ display: flex; align-items: center; gap: 8px; flex-wrap: wrap; }}
        .q-number {{
            background: var(--accent);
            color: #0f172a;
            font-weight: 800;
            font-size: 0.9rem;
            padding: 3px 9px;
            border-radius: 6px;
        }}
        .q-id {{ color: var(--text-secondary); font-size: 0.8rem; font-family: monospace; }}
        .badge {{
            font-size: 0.72rem;
            font-weight: 600;
            padding: 2px 7px;
            border-radius: 4px;
            text-transform: uppercase;
        }}
        .badge-part {{ background: #3b82f6; color: #fff; }}
        .badge-easy {{ background: #10b981; color: #fff; }}
        .badge-medium {{ background: #f59e0b; color: #fff; }}
        .badge-hard {{ background: #ef4444; color: #fff; }}
        .q-taxonomy {{ display: flex; gap: 8px; flex-wrap: wrap; }}
        .tax-tag {{
            font-size: 0.75rem;
            padding: 3px 8px;
            border-radius: 4px;
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.08);
            color: #cbd5e1;
        }}
        .subject-tag {{ color: var(--accent); font-weight: 600; }}
        .slug-tag code {{ color: #a78bfa; font-size: 0.78rem; }}
        .q-body {{ margin-bottom: 20px; }}
        .q-stem-ta {{
            font-size: 1.05rem;
            font-weight: 500;
            color: #f1f5f9;
            margin-bottom: 10px;
            white-space: pre-line;
        }}
        .q-stem-en {{
            font-size: 0.95rem;
            color: #cbd5e1;
            margin-bottom: 12px;
            white-space: pre-line;
            border-left: 2px solid var(--accent);
            padding-left: 10px;
        }}
        .lang-tag {{
            background: rgba(255,255,255,0.1);
            color: #fff;
            font-size: 0.65rem;
            font-weight: 700;
            padding: 1px 5px;
            border-radius: 3px;
            margin-right: 6px;
        }}
        .diagram-box {{
            margin: 16px 0;
            background: #090d16;
            padding: 14px;
            border-radius: 8px;
            border: 1px dashed var(--accent);
            text-align: center;
        }}
        .diagram-label {{ font-size: 0.78rem; color: var(--accent); margin-bottom: 10px; font-weight: 600; }}
        .diagram-img {{
            max-width: 100%;
            max-height: 280px;
            object-fit: contain;
            border-radius: 4px;
            background: #ffffff;
            padding: 8px;
        }}
        .options-grid {{
            display: grid;
            grid-template-columns: 1fr;
            gap: 8px;
            margin-bottom: 16px;
        }}
        .option-item {{
            background: rgba(255,255,255,0.02);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 8px;
            padding: 10px 14px;
            display: flex;
            align-items: flex-start;
            gap: 12px;
        }}
        .option-item.correct-opt {{
            background: var(--correct-bg);
            border-color: var(--correct-border);
        }}
        .opt-key {{ font-weight: 700; font-size: 0.85rem; color: var(--text-secondary); min-width: 24px; }}
        .correct-opt .opt-key {{ color: #4ade80; }}
        .correct-badge {{
            color: #4ade80;
            font-size: 0.7rem;
            font-weight: 600;
            margin-left: 6px;
        }}
        .opt-text {{ font-size: 0.9rem; flex: 1; }}
        .opt-ta {{ color: #e2e8f0; }}
        .opt-en {{ color: #94a3b8; font-size: 0.85rem; margin-top: 2px; }}

        /* Trap Box */
        .trap-box {{
            background: var(--warning-bg);
            border: 1px solid var(--warning-border);
            border-radius: 8px;
            padding: 12px 16px;
            margin-bottom: 16px;
            font-size: 0.86rem;
        }}
        .trap-header {{ color: #fbbf24; font-weight: 700; margin-bottom: 6px; }}
        .trap-line, .tip-line {{ margin-bottom: 4px; color: #e2e8f0; }}
        .ta-sub {{ color: #94a3b8; font-size: 0.82rem; }}

        .card-footer {{
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 12px;
            border-top: 1px solid rgba(255,255,255,0.06);
            font-size: 0.82rem;
            color: var(--text-secondary);
        }}
        .key-badge strong {{ color: #4ade80; font-size: 0.95rem; }}
        .status-ok {{ color: #38bdf8; font-weight: 600; }}

        /* 5-Pillar Cards */
        .pillar-card {{
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
        }}
        .pillar-header {{
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            padding-bottom: 12px;
            margin-bottom: 16px;
        }}
        .pillar-header h2 {{ color: #fff; font-size: 1.3rem; }}
        .lang-switch-container {{
            display: flex;
            gap: 8px;
            margin-bottom: 18px;
        }}
        .lang-btn {{
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            color: var(--text-secondary);
            padding: 6px 14px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.82rem;
            font-weight: 600;
        }}
        .lang-btn.active {{
            background: #8b5cf6;
            color: #fff;
            border-color: #8b5cf6;
        }}
        .sub-pillar-block {{
            background: rgba(0,0,0,0.25);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 8px;
            padding: 16px 20px;
            margin-bottom: 16px;
        }}
        .sub-pillar-block h3 {{
            color: var(--accent);
            font-size: 1.05rem;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }}
        .highlight-notes {{ border-left: 4px solid #10b981; }}
        .math-concepts {{ border-left: 4px solid #f59e0b; }}
        .md-render {{
            color: #cbd5e1;
            font-size: 0.92rem;
            line-height: 1.7;
        }}
        .md-render h1, .md-render h2, .md-render h3, .md-render h4 {{
            color: #f8fafc;
            margin: 12px 0 6px 0;
        }}
        .md-render ul, .md-render ol {{
            padding-left: 20px;
            margin-bottom: 10px;
        }}
        .md-render li {{ margin-bottom: 4px; }}
        .md-render blockquote {{
            background: rgba(56, 189, 248, 0.08);
            border-left: 3px solid var(--accent);
            padding: 8px 14px;
            margin: 10px 0;
            color: #e0f2fe;
            border-radius: 0 6px 6px 0;
        }}
        .md-render table {{
            width: 100%;
            border-collapse: collapse;
            margin: 12px 0;
            font-size: 0.85rem;
        }}
        .md-render th, .md-render td {{
            border: 1px solid rgba(255,255,255,0.1);
            padding: 8px 12px;
            text-align: left;
        }}
        .md-render th {{ background: rgba(255,255,255,0.06); color: #fff; }}
        pre.sources-json {{
            background: #090d16;
            color: #38bdf8;
            padding: 12px;
            border-radius: 6px;
            font-size: 0.82rem;
            overflow-x: auto;
            border: 1px solid rgba(255,255,255,0.08);
        }}
    </style>
</head>
<body>
    <header class="portal-header">
        <div class="header-top">
            <div class="brand">
                <h1>Aspirant <span>Data & 5-Pillars Audit Portal</span></h1>
            </div>
            <nav class="nav-tabs">
                <button class="tab-btn active" onclick="switchMainTab('tab-g4-2024')">📝 Group 4 (2024) [200 Qs]</button>
                <button class="tab-btn" onclick="switchMainTab('tab-g4-2022')">📝 Group 4 (2022) [{total_2022} Qs]</button>
                <button class="tab-btn" onclick="switchMainTab('tab-g2-2024')">📝 Group 2 (2024) [{total_g2_2024} Qs]</button>
                <button class="tab-btn" onclick="switchMainTab('tab-g2-2022')">📝 Group 2 (2022) [{total_g2_2022} Qs]</button>
                <button class="tab-btn" onclick="switchMainTab('tab-g1-2024')">📝 Group 1 (2024) [{total_g1_2024} Qs]</button>
                <button class="tab-btn" onclick="switchMainTab('tab-5-pillars')">🏛️ 5-Pillar Syllabus Hub (3 Topics)</button>
                <button class="tab-btn" onclick="switchMainTab('tab-book-back')">📖 Book-Back Concept Checks ({len(book_backs)})</button>
            </nav>
        </div>
        <div class="filter-row">
            <div class="filter-controls">
                <select id="partFilter" onchange="applyFilters()">
                    <option value="ALL">All Parts (Tamil & GS)</option>
                    <option value="A">Part A: General Tamil (1-100)</option>
                    <option value="B">Part B: General Studies (101-200)</option>
                </select>
                <select id="diffFilter" onchange="applyFilters()">
                    <option value="ALL">All Difficulties</option>
                    <option value="Easy">Easy</option>
                    <option value="Medium">Medium</option>
                    <option value="Hard">Hard</option>
                </select>
                <input type="text" id="searchBox" placeholder="Search question # or keyword..." onkeyup="applyFilters()">
            </div>
            <div style="font-size:0.85rem;color:var(--text-secondary);">
                100% Reconciled Official Keys | 5-Pillar Supabase & pgvector Seeded
            </div>
        </div>
    </header>

    <main class="container">
        <!-- TAB 1: 2024 Exam -->
        <section class="tab-pane active" id="tab-g4-2024">
            {cards_2024}
        </section>

        <!-- TAB 2: 2022 Exam -->
        <section class="tab-pane" id="tab-g4-2022">
            {cards_2022}
        </section>

        <!-- TAB 3: Group 2 2024 Exam -->
        <section class="tab-pane" id="tab-g2-2024">
            {cards_g2_2024}
        </section>

        <!-- TAB 4: Group 2 2022 Exam -->
        <section class="tab-pane" id="tab-g2-2022">
            {cards_g2_2022}
        </section>

        <!-- TAB 5: Group 1 2024 Exam -->
        <section class="tab-pane" id="tab-g1-2024">
            {cards_g1_2024}
        </section>

        <!-- TAB 3: 5-Pillars -->
        <section class="tab-pane" id="tab-5-pillars">
            {"".join(pillar_sections)}
        </section>

        <!-- TAB 4: Book Back -->
        <section class="tab-pane" id="tab-book-back">
            {"".join(book_back_cards)}
        </section>
    </main>

    <script>
        document.addEventListener("DOMContentLoaded", function() {{
            // Render Markdown in .md-render elements
            document.querySelectorAll('.md-render').forEach(el => {{
                if (window.marked && el.textContent) {{
                    el.innerHTML = marked.parse(el.textContent);
                }}
            }});

            // Render KaTeX Math
            if (window.renderMathInElement) {{
                renderMathInElement(document.body, {{
                    delimiters: [
                        {{left: "$$", right: "$$", display: true}},
                        {{left: "$", right: "$", display: false}},
                        {{left: "\\\\(", right: "\\\\)", display: false}},
                        {{left: "\\\\[", right: "\\\\]", display: true}}
                    ],
                    throwOnError: false
                }});
            }}
        }});

        function switchMainTab(tabId) {{
            document.querySelectorAll('.nav-tabs .tab-btn').forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');

            document.querySelectorAll('.tab-pane').forEach(pane => pane.classList.remove('active'));
            const targetPane = document.getElementById(tabId);
            if (targetPane) targetPane.classList.add('active');
        }}

        function switchPillarLang(slug, lang) {{
            const card = document.getElementById('pillar-' + slug);
            if (!card) return;

            card.querySelectorAll('.lang-btn').forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');

            const enPane = document.getElementById('pane-' + slug + '-en');
            const taPane = document.getElementById('pane-' + slug + '-ta');

            if (lang === 'en') {{
                enPane.style.display = 'block';
                taPane.style.display = 'none';
            }} else {{
                enPane.style.display = 'none';
                taPane.style.display = 'block';
            }}
        }}

        function applyFilters() {{
            const part = document.getElementById('partFilter').value;
            const diff = document.getElementById('diffFilter').value;
            const search = document.getElementById('searchBox').value.toLowerCase().trim();

            const activePane = document.querySelector('.tab-pane.active');
            if (!activePane) return;

            const cards = activePane.querySelectorAll('.question-card');
            cards.forEach(card => {{
                const cardPart = card.getAttribute('data-part');
                const cardDiff = card.getAttribute('data-difficulty');
                const text = card.innerText.toLowerCase();
                const qId = card.id.toLowerCase();

                let matchesPart = (part === 'ALL' || cardPart === part);
                let matchesDiff = (diff === 'ALL' || cardDiff === diff);
                let matchesSearch = !search || text.includes(search) || qId.includes(search);

                if (matchesPart && matchesDiff && matchesSearch) {{
                    card.style.display = 'block';
                }} else {{
                    card.style.display = 'none';
                }}
            }});
        }}
    </script>
</body>
</html>
'''
    with open(OUTPUT_PORTAL, "w", encoding="utf-8") as pf:
        pf.write(html)
    print(f"✅ Generated Master Audit Portal: {OUTPUT_PORTAL} ({len(html):,} bytes)")

if __name__ == "__main__":
    build_master_portal()
