import re
from typing import List, Dict, Any, Optional, Tuple
from processors.text_cleaner import TextCleaner

class QuestionParser:
    """
    Extracts individual bilingual multiple-choice questions from examination papers.
    Handles dual-column layouts, Tamil and English text blocks, and options A through E.
    """

    def __init__(self, exam_group: str = "Group 4", exam_year: int = 2024):
        self.exam_group = exam_group
        self.exam_year = exam_year

    def parse_text(self, text: str, source_page: int = 1, answer_keys: Optional[Dict[int, str]] = None) -> List[Dict[str, Any]]:
        """
        Splits raw text into separate question records.
        """
        questions = []
        cleaned_text = TextCleaner.normalize_text(text)
        cleaned_text = TextCleaner.remove_headers_and_footers(cleaned_text)

        # Regex to detect question starters like:
        # "1. ", "101. ", "102) ", "\n103. "
        q_start_pattern = re.compile(r'(?:^|\n)\s*(?:Q\.?\s*)?(\d{1,3})\s*[\.\)]\s*', re.MULTILINE)
        matches = list(q_start_pattern.finditer(cleaned_text))

        if not matches:
            return questions

        for i, match in enumerate(matches):
            q_num = int(match.group(1))
            start_pos = match.end()
            end_pos = matches[i + 1].start() if i + 1 < len(matches) else len(cleaned_text)

            raw_block = cleaned_text[start_pos:end_pos].strip()
            parsed_q = self._parse_question_block(q_num, raw_block, source_page, answer_keys)
            if parsed_q:
                questions.append(parsed_q)

        return questions

    def _parse_question_block(
        self,
        q_num: int,
        block: str,
        source_page: int,
        answer_keys: Optional[Dict[int, str]] = None
    ) -> Optional[Dict[str, Any]]:
        # Options regex: captures (A), (B), (C), (D), (E) or A., B., C.
        option_pattern = re.compile(r'[\(\[]?([A-E])[\)\]\.]\s*', re.IGNORECASE)
        option_matches = list(option_pattern.finditer(block))

        if not option_matches:
            return None

        # Question statement is everything before the first option
        statement_block = block[:option_matches[0].start()].strip()
        en_statement, ta_statement = self._partition_languages(statement_block)

        # Parse each option
        options_dict_en = {}
        options_dict_ta = {}
        correct_opt = answer_keys.get(q_num) if answer_keys else None

        for idx, opt_match in enumerate(option_matches):
            opt_key = opt_match.group(1).upper()
            start_idx = opt_match.end()
            end_idx = option_matches[idx + 1].start() if idx + 1 < len(option_matches) else len(block)
            
            raw_opt_text = block[start_idx:end_idx].strip()
            opt_en, opt_ta = self._partition_languages(raw_opt_text)
            
            options_dict_en[opt_key] = opt_en or raw_opt_text
            if opt_ta:
                options_dict_ta[opt_key] = opt_ta

        q_code = f"TNPSC_{self.exam_group.replace(' ', '')}_{self.exam_year}_{q_num:04d}"

        return {
            "question_code": q_code,
            "exam_group": self.exam_group,
            "exam_year": self.exam_year,
            "question_number": q_num,
            "language": "Bilingual",
            "question_text_en": en_statement or statement_block,
            "question_text_ta": ta_statement,
            "options_en": options_dict_en,
            "options_ta": options_dict_ta,
            "correct_answer": correct_opt,
            "source_page": source_page,
            "verification_status": "pending_review",
            "has_diagram": "diagram" in block.lower() or "figure" in block.lower() or "படம்" in block
        }

    def _partition_languages(self, text: str) -> Tuple[str, Optional[str]]:
        """
        Splits bilingual content by checking line-by-line for Tamil Unicode script.
        """
        lines = [l.strip() for l in text.split('\n') if l.strip()]
        tamil_lines = []
        english_lines = []

        for line in lines:
            if TextCleaner.is_tamil_unicode(line):
                tamil_lines.append(line)
            else:
                english_lines.append(line)

        ta_text = " ".join(tamil_lines) if tamil_lines else None
        en_text = " ".join(english_lines) if english_lines else None

        # Handle slash-separated bilingual line e.g. "Newton's Second Law / நியூட்டனின் இரண்டாம் விதி"
        if not ta_text and "/" in text:
            parts = text.split("/", 1)
            if TextCleaner.is_tamil_unicode(parts[1]):
                en_text = parts[0].strip()
                ta_text = parts[1].strip()

        return (en_text or text, ta_text)

