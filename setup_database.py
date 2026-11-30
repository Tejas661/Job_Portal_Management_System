from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parent
DB_DIR = ROOT / "database"
DB_DIR.mkdir(exist_ok=True)
DB_PATH = DB_DIR / "job_portal.db"

schema = (ROOT / "sql" / "schema.sql").read_text(encoding="utf-8")
seed = (ROOT / "sql" / "seed_data.sql").read_text(encoding="utf-8")

if DB_PATH.exists():
    DB_PATH.unlink()

with sqlite3.connect(DB_PATH) as conn:
    conn.execute("PRAGMA foreign_keys = ON;")
    conn.executescript(schema)
    conn.executescript(seed)
    conn.commit()

print(f"Database created successfully: {DB_PATH}")
with sqlite3.connect(DB_PATH) as conn:
    for table, count in conn.execute("""
        SELECT name, (SELECT COUNT(*) FROM sqlite_master m2 WHERE m2.name = m1.name)
        FROM sqlite_master m1
        WHERE type='table' AND name NOT LIKE 'sqlite_%'
        ORDER BY name
    """):
        # Print actual row counts using a safe fixed table-name list below.
        pass
    for table in ["Students","Companies","Jobs","Applications","Skills","Student_Skills","Job_Skills","Interviews"]:
        count = conn.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
        print(f"{table}: {count} rows")
