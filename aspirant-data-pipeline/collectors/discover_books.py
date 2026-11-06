import requests
from bs4 import BeautifulSoup
import re
import json

def discover_all_books():
    headers = {'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'}
    standards = [6, 7, 8, 9, 10]
    catalog = []

    for std in standards:
        url = f'https://www.tntextbooks.in/p/{std}th-books.html'
        print(f"Scanning Standard {std} at {url}...")
        try:
            r = requests.get(url, timeout=12, headers=headers)
            if r.status_code != 200:
                print(f"Failed to fetch {url} (status: {r.status_code})")
                continue

            soup = BeautifulSoup(r.text, 'html.parser')
            for tr in soup.find_all('tr'):
                cols = [td.get_text(' ', strip=True) for td in tr.find_all('td')]
                links = [a['href'] for a in tr.find_all('a', href=True)]
                if len(cols) >= 2:
                    subject_text = cols[0].strip()
                    # Filter for core academic subjects
                    if any(s in subject_text.lower() for s in ['science', 'social', 'math', 'tamil', 'english', 'கணிதம்', 'அறிவியல்', 'சமூக']):
                        # Extract Google Drive or Cloudfront links
                        valid_links = [l for l in links if 'drive.google.com' in l or 'cloudfront.net' in l or '.pdf' in l]
                        if valid_links:
                            catalog.append({
                                'standard': std,
                                'raw_title': subject_text,
                                'links': valid_links
                            })
        except Exception as e:
            print(f"Error fetching Std {std}: {e}")

    print(f"\nTotal book entries cataloged: {len(catalog)}")
    with open('aspirant-data/tracker/discovered_books_catalog.json', 'w', encoding='utf-8') as f:
        json.dump(catalog, f, ensure_ascii=False, indent=2)

    return catalog

if __name__ == "__main__":
    discover_all_books()

