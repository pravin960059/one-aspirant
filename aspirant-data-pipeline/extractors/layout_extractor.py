import re
import json
from typing import List, Dict, Any, Optional

class TextbookLayoutExtractor:
    """
    Parses extracted textbook pages into atomic educational units:
    Standard -> Subject -> Unit -> Chapter -> Topic -> Concept
    Preserves exact source page references, formulas, and definitions.
    """

    def __init__(self):
        pass

    def parse_textbook_structure(
        self,
        pages: List[Dict[str, Any]],
        standard: int,
        subject: str,
        medium: str = "English"
    ) -> Dict[str, Any]:
        """
        Processes page text into structured Units, Chapters, Topics, and Concepts.
        """
        chapters: List[Dict[str, Any]] = []
        current_chapter: Optional[Dict[str, Any]] = None
        current_topic: Optional[Dict[str, Any]] = None

        # Regex patterns for Chapter, Unit, and Topic identification
        unit_pattern = re.compile(r'(?:UNIT|அலகு)\s*[-:]?\s*(\d{1,2})\s*[-:]?\s*([^\n\r]+)', re.IGNORECASE)
        topic_pattern = re.compile(r'^\s*(\d{1,2}\.\d{1,2}(?:\.\d{1,2})?)\s+([A-Z\u0B80-\u0BFF][^\n\r]+)', re.MULTILINE)

        for page in pages:
            page_num = page.get("page_number", 1)
            raw_text = page.get("raw_text", "")
            lines = raw_text.split('\n')

            # Check for Unit/Chapter declaration on page
            unit_match = unit_pattern.search(raw_text)
            if unit_match:
                unit_num = int(unit_match.group(1))
                unit_title = unit_match.group(2).strip()

                if current_chapter:
                    current_chapter["page_end"] = page_num - 1
                    chapters.append(current_chapter)

                current_chapter = {
                    "chapter_number": unit_num,
                    "unit_number": unit_num,
                    "unit_title": unit_title,
                    "title": unit_title,
                    "page_start": page_num,
                    "page_end": page_num,
                    "topics": []
                }
                current_topic = None

            # Look for numbered topics (e.g. "1.1 FORCE AND MOTION", "1.2 NEWTON'S LAWS OF MOTION")
            for line in lines:
                topic_match = topic_pattern.match(line)
                if topic_match:
                    topic_code = topic_match.group(1).strip()
                    topic_title = topic_match.group(2).strip()

                    if not current_chapter:
                        # Fallback chapter container
                        current_chapter = {
                            "chapter_number": int(topic_code.split('.')[0]) if '.' in topic_code else 1,
                            "unit_number": 1,
                            "unit_title": f"Chapter {topic_code.split('.')[0]}",
                            "title": f"Chapter {topic_code.split('.')[0]}",
                            "page_start": page_num,
                            "page_end": page_num,
                            "topics": []
                        }

                    current_topic = {
                        "topic_code": topic_code,
                        "name": topic_title,
                        "source_page": page_num,
                        "concepts": []
                    }
                    current_chapter["topics"].append(current_topic)

            # If inside a topic, extract concepts / definitions / formulas
            if current_topic and len(lines) > 2:
                self._extract_concepts_from_page(lines, current_topic, page_num)

        if current_chapter:
            current_chapter["page_end"] = pages[-1].get("page_number", current_chapter["page_start"])
            chapters.append(current_chapter)

        result = {
            "standard": standard,
            "subject": subject,
            "medium": medium,
            "chapters": chapters
        }

        return result

    def _extract_concepts_from_page(self, lines: List[str], current_topic: Dict[str, Any], page_num: int):
        """Identifies key concepts, formulas, and definitions from paragraph text."""
        buffer = []
        concept_title = ""

        for line in lines:
            line_str = line.strip()
            if not line_str:
                if concept_title and buffer:
                    content_text = " ".join(buffer).strip()
                    current_topic["concepts"].append({
                        "title": concept_title,
                        "content": content_text,
                        "source_page": page_num
                    })
                    buffer = []
                    concept_title = ""
                continue

            # Look for concept headings (e.g. "Inertia:", "Newton's First Law:", "Linear Momentum:")
            if ":" in line_str and len(line_str.split(":")[0]) < 50:
                parts = line_str.split(":", 1)
                concept_title = parts[0].strip()
                if parts[1].strip():
                    buffer.append(parts[1].strip())
            elif concept_title:
                buffer.append(line_str)

        if concept_title and buffer:
            current_topic["concepts"].append({
                "title": concept_title,
                "content": " ".join(buffer).strip(),
                "source_page": page_num
            })
