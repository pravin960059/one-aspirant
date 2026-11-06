from typing import List, Dict, Any, Tuple, Optional
import numpy as np

class EmbeddingMatcher:
    """
    Multilingual semantic embedding matcher for Tamil and English educational content.
    Computes dense vector representations using sentence-transformers and calculates cosine similarity.
    """

    def __init__(self, model_name: str = "sentence-transformers/paraphrase-multilingual-MiniLM-L12-v2"):
        self.model_name = model_name
        self.encoder = None
        self.is_ready = False
        self.topic_embeddings: Optional[np.ndarray] = None
        self.index: List[Dict[str, Any]] = []

    def initialize_model(self) -> bool:
        """Loads the sentence transformer model lazily."""
        try:
            from sentence_transformers import SentenceTransformer
            self.encoder = SentenceTransformer(self.model_name)
            self.is_ready = True
            return True
        except Exception as e:
            print(f"[EmbeddingMatcher] Info: SentenceTransformer not loaded ({e}). Using lexical fallback.")
            self.is_ready = False
            return False

    def build_topic_vectors(self, syllabus_index: List[Dict[str, Any]]):
        """Encodes all syllabus topic descriptions into embeddings."""
        self.index = syllabus_index
        if not self.is_ready or not self.encoder or not self.index:
            return

        texts = [entry.get("search_text", "") for entry in self.index]
        self.topic_embeddings = self.encoder.encode(texts, convert_to_numpy=True, show_progress_bar=False)

    def match(self, query_text: str, top_k: int = 5) -> List[Tuple[Dict[str, Any], float]]:
        """
        Calculates cosine similarity between question query and precomputed topic vectors.
        """
        if not self.is_ready or self.topic_embeddings is None or not self.encoder:
            return []

        q_vector = self.encoder.encode([query_text], convert_to_numpy=True)[0]
        norms = np.linalg.norm(self.topic_embeddings, axis=1) * np.linalg.norm(q_vector)
        norms[norms == 0] = 1e-10
        scores = np.dot(self.topic_embeddings, q_vector) / norms

        top_indices = np.argsort(scores)[::-1][:top_k]
        results = []
        for idx in top_indices:
            score = float(scores[idx])
            results.append((self.index[idx], round(score, 3)))

        return results

