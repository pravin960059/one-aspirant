import sqlite3

conn = sqlite3.connect('aspirant-data/tracker/extraction_state.sqlite')
c = conn.cursor()
c.execute("DELETE FROM extraction_state WHERE exam_id='TNPSC_G1_2024' AND page_number BETWEEN 65 AND 83")
print("Reset affected pages:", c.rowcount)
conn.commit()
