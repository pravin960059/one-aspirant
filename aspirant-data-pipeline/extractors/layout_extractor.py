import re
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
        current_concept: Optional[Dict[str, Any]] = None

        unit_pattern = re.compile(r'^\s*(?:UNIT|அலகு)\s*[-:]?\s*(\d{1,2})\s*[-:]?\s*([^\n\r]+)', re.IGNORECASE)
        topic_pattern = re.compile(r'^\s*(\d{1,2}\.\d{1,2}(?:\.\d{1,2})?)\s+([A-Z\u0B80-\u0BFF][^\n\r]+)', re.IGNORECASE)

        for page in pages:
            page_num = page.get("page_number", 1)
            raw_text = page.get("raw_text", "")
            lines = raw_text.split('\n')

            for line in lines:
                line_str = line.strip()
                if not line_str:
                    continue

                # 1. Check for Unit / Chapter Heading
                unit_match = unit_pattern.match(line_str)
                if unit_match:
                    unit_num = int(unit_match.group(1))
                    unit_title = unit_match.group(2).strip()

                    if current_concept and current_topic:
                        current_topic["concepts"].append(current_concept)
                        current_concept = None

                    if current_chapter:
                        current_chapter["page_end"] = page_num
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
                    continue

                # 2. Check for Topic Heading (e.g. 1.1 FORCE AND MOTION)
                topic_match = topic_pattern.match(line_str)
                if topic_match:
                    topic_code = topic_match.group(1).strip()
                    topic_title = topic_match.group(2).strip()

                    if current_concept and current_topic:
                        current_topic["concepts"].append(current_concept)
                        current_concept = None

                    if not current_chapter:
                        current_chapter = {
                            "chapter_number": 1,
                            "unit_number": 1,
                            "unit_title": f"Chapter 1",
                            "title": f"Chapter 1",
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
                    continue

                # 3. Check for Concept Heading / Definition (e.g. "Inertia:", "Snell's Law:")
                if current_topic:
                    if ":" in line_str and len(line_str.split(":")[0]) < 45:
                        parts = line_str.split(":", 1)
                        if current_concept:
                            current_topic["concepts"].append(current_concept)

                        current_concept = {
                            "title": parts[0].strip(),
                            "content": parts[1].strip() if parts[1].strip() else "",
                            "source_page": page_num
                        }
                    elif current_concept:
                        current_concept["content"] = f"{current_concept['content']} {line_str}".strip()

            if current_concept and current_topic:
                current_topic["concepts"].append(current_concept)
                current_concept = None

        if current_chapter:
            current_chapter["page_end"] = pages[-1].get("page_number", current_chapter["page_start"])
            chapters.append(current_chapter)

        return {
            "standard": standard,
            "subject": subject,
            "medium": medium,
            "chapters": chapters
        }
