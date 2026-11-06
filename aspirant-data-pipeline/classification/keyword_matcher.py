import re
from typing import List, Dict, Any, Tuple, Optional

STOPWORDS = {
    'the', 'is', 'at', 'which', 'on', 'a', 'an', 'and', 'or', 'in', 'of', 'to', 'for', 
    'by', 'with', 'from', 'as', 'it', 'its', 'this', 'that', 'these', 'those', 'are', 'was',
    'were', 'be', 'been', 'being', 'have', 'has', 'had', 'do', 'does', 'did', 'not', 'can',
    'could', 'should', 'would', 'may', 'might', 'must', 'shall', 'will', 'us', 'we', 'called',
    'known', 'find', 'if', 'equal'
}

class KeywordMatcher:
    """
    Fast, deterministic keyword and token-overlap matcher for Tamil and English educational terms.
    Uses stopword filtering, title weighting, and concept key-term bonuses.
    """

    def __init__(self, syllabus_index: Optional[List[Dict[str, Any]]] = None):
        self.index = syllabus_index or []

    def set_index(self, index: List[Dict[str, Any]]):
        self.index = index

    def match(self, query_text: str, top_k: int = 5) -> List[Tuple[Dict[str, Any], float]]:
        if not self.index:
            return []

        # Tokenize and remove stopwords
        all_tokens = [t.lower() for t in re.findall(r'\w+', query_text)]
        meaningful_query = set(t for t in all_tokens if t not in STOPWORDS and len(t) > 2)

        if not meaningful_query:
            meaningful_query = set(all_tokens)

        scored_candidates = []

        for entry in self.index:
            search_text = entry.get("search_text", "").lower()
            topic_title = entry.get("topic", "").lower()
            chapter_title = entry.get("chapter", "").lower()
            key_terms = [k.lower() for k in entry.get("key_terms", [])]

            target_tokens = set(t for t in re.findall(r'\w+', search_text) if t not in STOPWORDS)
            overlap = meaningful_query.intersection(target_tokens)

            if not overlap:
                continue

            # Base Jaccard on meaningful tokens
            jaccard = len(overlap) / float(len(meaningful_query.union(target_tokens)) or 1)

            # Bonus for overlap with Topic or Chapter title
            title_tokens = set(re.findall(r'\w+', f"{topic_title} {chapter_title}"))
            title_overlap = meaningful_query.intersection(title_tokens)
            title_bonus = min(0.40, len(title_overlap) * 0.20)

            # Bonus for exact key terms matching
            term_matches = sum(1 for term in key_terms if term in query_text.lower())
            term_bonus = min(0.40, term_matches * 0.20)

            raw_score = (jaccard * 3.0) + title_bonus + term_bonus
            score = min(0.99, max(0.1, raw_score))

            scored_candidates.append((entry, round(score, 3)))

        scored_candidates.sort(key=lambda x: x[1], reverse=True)
        return scored_candidates[:top_k]
