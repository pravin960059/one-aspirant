import re
from typing import Dict, Any, List, Optional

class AnswerValidator:
    """
    Validates and reconciles TNPSC answer keys against extracted questions.
    Flags questions with revised keys, challenged answers, or multiple valid options.
    """

    def __init__(self):
        pass

    def parse_key_text(self, raw_key_text: str) -> Dict[int, Dict[str, Any]]:
        """
        Parses official answer key document lines.
        Handles patterns like:
          - "101. B"
          - "102. C (Revised to D)"
          - "103. All Correct / Withdrawn"
        """
        results: Dict[int, Dict[str, Any]] = {}
        pattern = re.compile(
            r'(?:Q\.?\s*)?(\d{1,3})\s*[\.\:\-\|\)]\s*([A-E])(?:\s*(?:revised\s*to|\/)\s*([A-E]))?(?:\s*\|\s*([^\n\r]+))?',
            re.IGNORECASE
        )

        for match in pattern.finditer(raw_key_text):
            q_num = int(match.group(1))
            official_opt = match.group(2).upper()
            revised_opt = match.group(3).upper() if match.group(3) else None
            remarks = match.group(4).strip() if match.group(4) else None

            results[q_num] = {
                "question_number": q_num,
                "official_option": official_opt,
                "final_option": revised_opt or official_opt,
                "is_revised": revised_opt is not None,
                "is_challenged": revised_opt is not None or (remarks and "challenge" in remarks.lower()),
                "remarks": remarks
            }

        return results

    def validate_question_batch(
        self,
        questions: List[Dict[str, Any]],
        keys: Dict[int, Dict[str, Any]]
    ) -> List[Dict[str, Any]]:
        """
        Attaches verified keys to question objects and flags discrepancies.
        """
        for q in questions:
            q_num = q.get("question_number", 0)
            key_data = keys.get(q_num)

            if key_data:
                q["correct_answer"] = key_data["final_option"]
                q["is_key_revised"] = key_data["is_revised"]
                q["is_key_challenged"] = key_data["is_challenged"]
                q["key_remarks"] = key_data["remarks"]
            else:
                q["correct_answer"] = None
                q["is_key_revised"] = False
                q["is_key_challenged"] = False
                q["verification_status"] = "needs_manual_review"

        return questions

