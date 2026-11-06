import fitz

doc = fitz.open("aspirant-data/sources/textbooks/standard_08/science/tamil/std08_sci_ta.pdf")
print("Standard 8 Science PDF opened successfully!")
print(f"Total pages: {len(doc)}")
for i in range(min(5, len(doc))):
    txt = doc[i].get_text("text").strip()
    if txt:
        clean_preview = txt[:120].replace('\n', ' ')
        print(f"Page {i+1} ({len(txt)} chars): {clean_preview}")
doc.close()

