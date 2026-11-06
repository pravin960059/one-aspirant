from typing import List, Dict, Any, Optional
from classification.keyword_matcher import KeywordMatcher
from classification.embedding_matcher import EmbeddingMatcher

class TopicClassifier:
    """
    Connects TNPSC exam questions to Samacheer Kalvi master syllabus hierarchy.
    Performs hybrid classification (Keyword + Semantic Embeddings) and produces:
    - Multi-level mapping: Standard -> Subject -> Unit -> Chapter -> Topic -> Concept
    - Top 3-5 candidates with relevance scores
    - Confidence scoring (>= 0.80 -> pending_review, < 0.80 -> needs_manual_review)
    - Fallback classification for non-textbook areas (Current Affairs, Aptitude & Mental Ability, General Knowledge)
    """

    def __init__(self, use_embeddings: bool = False):
        self.keyword_matcher = KeywordMatcher()
        self.embedding_matcher = EmbeddingMatcher()
        self.use_embeddings = use_embeddings
        if use_embeddings:
            self.embedding_matcher.initialize_model()

    def build_index_from_syllabus(self, structured_syllabus: Dict[str, Any]):
        """
        Builds topic registry index from structured syllabus data.
        """
        index_entries = []
        std = structured_syllabus.get("standard", 10)
        subj = structured_syllabus.get("subject", "General Studies")
        medium = structured_syllabus.get("medium", "English")

        for ch in structured_syllabus.get("chapters", []):
            ch_num = ch.get("chapter_number", 1)
            ch_title = ch.get("title", "")
            unit_title = ch.get("unit_title", ch_title)

            for top in ch.get("topics", []):
                top_code = top.get("topic_code", "")
                top_name = top.get("name", "")

                concept_titles = [c.get("title", "") for c in top.get("concepts", [])]
                concept_contents = [c.get("content", "") for c in top.get("concepts", [])]

                search_text = f"{subj} {unit_title} {ch_title} {top_name} {' '.join(concept_titles)} {' '.join(concept_contents)}"

                entry = {
                    "standard": std,
                    "subject": subj,
                    "unit": unit_title,
                    "chapter": ch_title,
                    "chapter_number": ch_num,
                    "topic": top_name,
                    "topic_code": top_code,
                    "key_terms": concept_titles,
                    "search_text": search_text
                }
                index_entries.append(entry)

        # Non-textbook / general area fallbacks as required by blueprint
        general_areas = [
            {"subject": "Aptitude and Mental Ability", "topic": "Simplification, Percentage, Ratio, LCM & HCF", "search_text": "mathematics aptitude reasoning simplification percentage ratio hcf lcm time work compound interest"},
            {"subject": "Current Affairs", "topic": "National & International Events", "search_text": "current affairs awards summit scheme appointment sports defense government policy"},
            {"subject": "General Knowledge", "topic": "Static GK", "search_text": "first in india largest highest capital currency headquarters"}
        ]
        for ga in general_areas:
            index_entries.append({
                "standard": None,
                "subject": ga["subject"],
                "unit": ga["subject"],
                "chapter": ga["subject"],
                "chapter_number": 0,
                "topic": ga["topic"],
                "topic_code": "GEN_01",
                "key_terms": ga["topic"].split(", "),
                "search_text": ga["search_text"]
            })

        self.keyword_matcher.set_index(index_entries)
        if self.use_embeddings and self.embedding_matcher.is_ready:
            self.embedding_matcher.build_topic_vectors(index_entries)

    def classify_question(self, question: Dict[str, Any], top_k: int = 3) -> Dict[str, Any]:
        """
        Classifies an extracted question against the syllabus.
        Attaches top candidates and sets verification status.
        """
        query_text = f"{question.get('question_text_en', '')} {question.get('question_text_ta', '')} "
        for opt in question.get("options_en", {}).values():
            query_text += f"{opt} "

        candidates = []
        if self.use_embeddings and self.embedding_matcher.is_ready:
            candidates = self.embedding_matcher.match(query_text, top_k=top_k)

        if not candidates:
            candidates = self.keyword_matcher.match(query_text, top_k=top_k)

        if candidates:
            best_match, best_score = candidates[0]
            question["suggested_classification"] = {
                "standard": best_match["standard"],
                "subject": best_match["subject"],
                "unit": best_match["unit"],
                "chapter": best_match["chapter"],
                "topic": best_match["topic"],
                "confidence_score": best_score
            }
            question["candidate_topics"] = [
                {
                    "subject": c[0]["subject"],
                    "chapter": c[0]["chapter"],
                    "topic": c[0]["topic"],
                    "score": c[1]
                }
                for c in candidates
            ]

            # High confidence threshold as defined in blueprint
            if best_score >= 0.75:
                question["verification_status"] = "pending_review"
            else:
                question["verification_status"] = "needs_manual_review"
        else:
            question["suggested_classification"] = {
                "subject": "General Knowledge",
                "topic": "Unclassified",
                "confidence_score": 0.0
            }
            question["verification_status"] = "needs_manual_review"

        return question

