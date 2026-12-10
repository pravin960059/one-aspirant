import os
import re
import json
import fitz

TEXTBOOKS_DIR = "aspirant-data/sources/textbooks"

def inspect_all_books():
    books_data = []

    for root, dirs, files in os.walk(TEXTBOOKS_DIR):
        for f in files:
            if not f.endswith(".pdf"):
                continue
            
            pdf_path = os.path.join(root, f)
            rel_path = os.path.relpath(pdf_path, TEXTBOOKS_DIR)
            parts = rel_path.split(os.sep)
            
            std = parts[0] if len(parts) > 0 else "unknown"
            subj = parts[1] if len(parts) > 1 else "unknown"
            lang = parts[2] if len(parts) > 2 else "unknown"

            doc = fitz.open(pdf_path)
            total_pages = len(doc)

            # Check pages 0 to 8 AND last 3 pages
            pages_to_check = list(range(min(9, total_pages))) + list(range(max(0, total_pages - 3), total_pages))
            pages_to_check = sorted(list(set(pages_to_check)))

            found_editions = []
            found_reprints = []
            imprint_snippets = []

            for p_idx in pages_to_check:
                page_text = doc[p_idx].get_text()
                
                # Check for "First Edition"
                fe = re.findall(r"(?:First Edition|முதல்\s*பதிப்பு)[^\d\n]*([12][0-9]{3})", page_text, re.IGNORECASE)
                if fe:
                    found_editions.extend(fe)

                # Check for "Revised Edition"
                re_match = re.findall(r"(?:Revised Edition|திருத்திய\s*பதிப்பு)[^\d\n]*([12][0-9]{3}(?:[,\s–\-]+[12][0-9]{3})*)", page_text, re.IGNORECASE)
                if re_match:
                    found_reprints.extend(re_match)

                # Check for "Reprint"
                rp = re.findall(r"(?:Reprint|மறுபதிப்பு)[^\d\n]*([12][0-9]{3}(?:[,\s–\-]+[12][0-9]{3})*)", page_text, re.IGNORECASE)
                if rp:
                    found_reprints.extend(rp)

                # Check general copyright or edition line
                lines = page_text.splitlines()
                for line in lines:
                    if any(k in line.lower() for k in ["edition", "reprint", "பதிப்பு", "பாடநூல் உருவாக்க"]):
                        imprint_snippets.append(line.strip())

            all_years = []
            for y_str in (found_editions + found_reprints + imprint_snippets):
                for y in re.findall(r"(?:201[89]|202[0-6])", str(y_str)):
                    all_years.append(int(y))

            latest_year = max(all_years) if all_years else None
            first_year = min(all_years) if all_years else None

            books_data.append({
                "filename": f,
                "relative_path": rel_path,
                "standard": std,
                "subject": subj,
                "language": lang,
                "total_pages": total_pages,
                "first_edition_year": first_year,
                "latest_reprint_year": latest_year,
                "all_detected_years": sorted(list(set(all_years))),
                "editions_raw": found_editions,
                "reprints_raw": found_reprints,
                "imprint_snippet": imprint_snippets[:3]
            })

    # Summary
    print("=" * 85)
    print(f"📚 COMPLETE SAMACHEER KALVI TEXTBOOK EDITION VERIFICATION ({len(books_data)} BOOKS)")
    print("=" * 85)

    year_distribution = {}
    for b in books_data:
        yr = b["latest_reprint_year"] or "Unknown"
        year_distribution[yr] = year_distribution.get(yr, 0) + 1

    print("\n📊 Latest Edition / Reprint Distribution across the 54 Textbooks:")
    for yr in sorted(year_distribution.keys(), key=lambda x: str(x), reverse=True):
        print(f"  • Year {yr}: {year_distribution[yr]} books")

    standards = sorted(list(set(b["standard"] for b in books_data)))
    for s in standards:
        std_books = [b for b in books_data if b["standard"] == s]
        print(f"\n📁 {s.upper()} ({len(std_books)} Books):")
        for b in std_books:
            years_str = ", ".join(str(y) for y in b["all_detected_years"]) or "No year string found"
            latest = b["latest_reprint_year"]
            if latest and latest >= 2023:
                status = "🟢 Latest (2023-2025 Edition)"
            elif latest and latest >= 2020:
                status = "🟡 Current Revised (2020-2022 Edition)"
            elif latest and latest >= 2018:
                status = "🔵 New Syllabus Baseline (2018-2019)"
            else:
                status = "⚪ Unstated"
            print(f"  • {b['filename']:22s} | {b['subject']:15s} | {b['language']:7s} | Latest: {str(latest):4s} | {status}")

    out_json = "aspirant-data/tracker/textbooks_edition_audit.json"
    with open(out_json, "w", encoding="utf-8") as jf:
        json.dump(books_data, jf, indent=2, ensure_ascii=False)
    print(f"\n✅ Updated audit saved to: {out_json}")

if __name__ == "__main__":
    inspect_all_books()