import os
import sys
import json
import uuid
from datetime import datetime
from http.server import HTTPServer, SimpleHTTPRequestHandler
from urllib.parse import urlparse

BASE_DIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CLASSIFIED_JSON = os.path.join(BASE_DIR, "aspirant-data", "classified", "classified_questions.json")
SYLLABUS_JSON = os.path.join(BASE_DIR, "aspirant-data", "extracted", "std10_science_complete_real_syllabus.json")
REVIEWED_JSON = os.path.join(BASE_DIR, "aspirant-data", "reviewed", "approved_questions.json")
STATIC_DIR = os.path.join(os.path.dirname(__file__), "static")

class ReviewerHandler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=STATIC_DIR, **kwargs)

    def do_GET(self):
        parsed = urlparse(self.path)

        if parsed.path == "/api/questions":
            self._send_json(self._get_questions())
        elif parsed.path == "/api/syllabus":
            self._send_json(self._get_syllabus())
        else:
            # Serve static files or index.html
            if parsed.path == "/" or not os.path.exists(os.path.join(STATIC_DIR, parsed.path.lstrip("/"))):
                self.path = "/index.html"
            super().do_GET()

    def do_POST(self):
        parsed = urlparse(self.path)
        content_len = int(self.headers.get("Content-Length", 0))
        post_body = self.rfile.read(content_len)

        try:
            payload = json.loads(post_body.decode("utf-8")) if post_body else {}
        except Exception:
            payload = {}

        if parsed.path == "/api/update_question":
            res = self._update_question(payload)
            self._send_json(res)
        elif parsed.path == "/api/export_verified":
            res = self._export_verified()
            self._send_json(res)
        else:
            self.send_error(404, "Endpoint not found")

    def _send_json(self, data, status_code=200):
        body = json.dumps(data, ensure_ascii=False, indent=2).encode("utf-8")
        self.send_response(status_code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Access-Control-Allow-Origin", "*")
        self.end_headers()
        self.wfile.write(body)

    def _get_questions(self):
        if not os.path.exists(CLASSIFIED_JSON):
            return []
        with open(CLASSIFIED_JSON, "r", encoding="utf-8") as f:
            return json.load(f)

    def _get_syllabus(self):
        if not os.path.exists(SYLLABUS_JSON):
            return {}
        with open(SYLLABUS_JSON, "r", encoding="utf-8") as f:
            return json.load(f)

    def _update_question(self, update_data):
        q_code = update_data.get("question_code")
        questions = self._get_questions()
        found = False

        for q in questions:
            if q.get("question_code") == q_code:
                # Update editable fields
                if "question_text_en" in update_data:
                    q["question_text_en"] = update_data["question_text_en"]
                if "question_text_ta" in update_data:
                    q["question_text_ta"] = update_data["question_text_ta"]
                if "options_en" in update_data:
                    q["options_en"] = update_data["options_en"]
                if "options_ta" in update_data:
                    q["options_ta"] = update_data["options_ta"]
                if "correct_answer" in update_data:
                    q["correct_answer"] = update_data["correct_answer"]
                if "suggested_classification" in update_data:
                    q["suggested_classification"] = update_data["suggested_classification"]
                if "verification_status" in update_data:
                    q["verification_status"] = update_data["verification_status"]

                # Append human review audit entry
                reviewer = update_data.get("reviewer_name", "Admin Reviewer")
                review_log = {
                    "id": str(uuid.uuid4()),
                    "reviewer": reviewer,
                    "status": update_data.get("verification_status", q.get("verification_status")),
                    "reviewed_at": datetime.now().isoformat(),
                    "notes": update_data.get("review_notes", "Verified via Admin Review Portal")
                }
                if "review_logs" not in q:
                    q["review_logs"] = []
                q["review_logs"].append(review_log)

                found = True
                break

        if found:
            with open(CLASSIFIED_JSON, "w", encoding="utf-8") as f:
                json.dump(questions, f, ensure_ascii=False, indent=2)
            return {"success": True, "message": f"Question {q_code} updated successfully"}
        else:
            return {"success": False, "error": f"Question {q_code} not found"}

    def _export_verified(self):
        questions = self._get_questions()
        approved = [q for q in questions if q.get("verification_status") == "approved"]

        os.makedirs(os.path.dirname(REVIEWED_JSON), exist_ok=True)
        with open(REVIEWED_JSON, "w", encoding="utf-8") as f:
            json.dump(approved, f, ensure_ascii=False, indent=2)

        # Also trigger Supabase SQL generator
        sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), "..")))
        try:
            from database.import_questions import QuestionImporter
            importer = QuestionImporter()
            verified_sql_path = os.path.join(BASE_DIR, "aspirant-data", "cleaned", "supabase_verified_questions_seed.sql")
            importer.generate_sql_migration(approved, verified_sql_path)
            sql_msg = f"Generated {verified_sql_path}"
        except Exception as e:
            sql_msg = f"SQL export note: {e}"

        return {
            "success": True,
            "approved_count": len(approved),
            "export_file": REVIEWED_JSON,
            "sql_note": sql_msg
        }

def start_server(port=8080):
    server = HTTPServer(("127.0.0.1", port), ReviewerHandler)
    print("=" * 80)
    print(f"🚀 Aspirant Admin Verification Portal running at: http://127.0.0.1:{port}")
    print("=" * 80)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        print("\nStopping review server.")
        server.server_close()

if __name__ == "__main__":
    port = int(sys.argv[1]) if len(sys.argv) > 1 else 8080
    start_server(port)

