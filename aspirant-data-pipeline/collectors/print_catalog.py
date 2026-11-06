import json
from collections import defaultdict

with open('aspirant-data/tracker/discovered_books_catalog.json', 'r', encoding='utf-8') as f:
    catalog = json.load(f)

by_std = defaultdict(list)
for item in catalog:
    by_std[item['standard']].append(item)

for std in [6, 7, 8, 9, 10]:
    print(f"\n==================== STANDARD {std} ====================")
    seen = set()
    for b in by_std[std]:
        title = b['raw_title']
        if title not in seen:
            seen.add(title)
            print(f"  • {title} [Available links: {len(b['links'])}]")

