import json

with open('aspirant-data/tracker/discovered_books_catalog.json', 'r', encoding='utf-8') as f:
    catalog = json.load(f)

for std in [6, 7, 8, 9, 10]:
    print(f"\n=== STANDARD {std} SAMPLE LINKS ===")
    std_items = [c for c in catalog if c['standard'] == std]
    seen = set()
    for item in std_items:
        title = item['raw_title']
        if title not in seen and item['links']:
            seen.add(title)
            print(f"  • {title[:35]:35} -> {item['links'][0]}")

