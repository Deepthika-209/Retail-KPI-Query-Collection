
import sqlite3

conn = sqlite3.connect("retail.db")

# Enable foreign key enforcement
conn.execute("PRAGMA foreign_keys = ON")

try:
    # Try inserting a sale for a nonexistent product
    conn.execute("""
        INSERT INTO sales
        VALUES (99, 999, 1, 500, 'Hyderabad', '2026-11-20')
    """)

    conn.commit()
    print("ERROR: Invalid sale was accepted")

except sqlite3.IntegrityError as e:
    print("SUCCESS: Invalid foreign key rejected")
    print("Reason:", e)
    conn.rollback()

finally:
    conn.close()
