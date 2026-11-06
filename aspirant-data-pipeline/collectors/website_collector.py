import os
import re
import time
import requests
from bs4 import BeautifulSoup
from typing import List, Dict, Any, Optional

class WebsiteCollector:
    """
    Crawls and extracts PDF document links and metadata from permitted official portals:
    1. Tamil Nadu Textbook Corporation (textbookcorp.in)
    2. TNPSC Previous Question Papers & Answer Keys (tnpsc.gov.in)
    """

    def __init__(self, user_agent: str = "Aspirant-Educational-Collector/1.0 (+https://aspirant.local)"):
        self.headers = {"User-Agent": user_agent}

    def fetch_page(self, url: str) -> Optional[str]:
        """Fetches page content with polite request headers and timeout."""
        try:
            resp = requests.get(url, headers=self.headers, timeout=15)
            if resp.status_code == 200:
                return resp.text
            print(f"[WebsiteCollector] Warning: Received status {resp.status_code} for {url}")
            return None
        except Exception as e:
            print(f"[WebsiteCollector] Connection error fetching {url}: {e}")
            return None

    def discover_tnpsc_question_links(self, base_url: str = "https://www.tnpsc.gov.in/english/previous-questions.html") -> List[Dict[str, str]]:
        """
        Parses the TNPSC previous question papers table and extracts year, exam name, and PDF links.
        """
        html = self.fetch_page(base_url)
        if not html:
            return []

        soup = BeautifulSoup(html, "html.parser")
        results = []

        # Find tables containing question paper links
        for row in soup.find_all("tr"):
            cols = row.find_all("td")
            if len(cols) >= 3:
                exam_title = cols[1].get_text(strip=True)
                links = row.find_all("a", href=True)
                for link in links:
                    href = link["href"]
                    if href.endswith(".pdf"):
                        full_url = href if href.startswith("http") else f"https://www.tnpsc.gov.in{href}"
                        results.append({
                            "title": exam_title,
                            "pdf_url": full_url,
                            "link_text": link.get_text(strip=True)
                        })

        return results

    def download_pdf(self, url: str, dest_path: str) -> bool:
        """
        Downloads a PDF from a permitted source URL to the designated local path.
        Preserves original bytes without modification.
        """
        try:
            os.makedirs(os.path.dirname(dest_path), exist_ok=True)
            with requests.get(url, headers=self.headers, stream=True, timeout=30) as r:
                r.raise_for_status()
                with open(dest_path, "wb") as f:
                    for chunk in r.iter_content(chunk_size=16384):
                        f.write(chunk)
            print(f"[WebsiteCollector] Successfully saved: {dest_path}")
            return True
        except Exception as e:
            print(f"[WebsiteCollector] Failed to download {url}: {e}")
            return False

