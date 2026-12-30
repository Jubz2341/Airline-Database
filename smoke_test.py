"""Validate the schema and seed data in a temporary SQLite database.

This is a compatibility smoke test, not a substitute for testing MySQL-specific
syntax and queries on a MySQL server. No existing database is modified.
"""
from pathlib import Path
import re
import sqlite3

ROOT = Path(__file__).resolve().parent
EXPECTED = {"AIRPORT": 5, "FLIGHT": 7, "FLIGHT_LEG": 6,
            "LEG_INSTANCE": 6, "FARE": 6, "SEAT_RESERVATION": 10}


def compatible_sql(filename):
    source = (ROOT / filename).read_text()
    return re.sub(r"(?im)^\s*(CREATE DATABASE IF NOT EXISTS Airline;|USE Airline;|COMMIT;)\s*", "", source)


with sqlite3.connect(":memory:") as db:
    db.execute("PRAGMA foreign_keys = ON")
    db.executescript(compatible_sql("anikori_airlineschema.sql"))
    db.executescript(compatible_sql("anikori_airlinedata.sql"))
    for table, expected in EXPECTED.items():
        count = db.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
        assert count == expected, (table, count, expected)
        print(f"{table}: {count} rows")
    assert not db.execute("PRAGMA foreign_key_check").fetchall()
    db.executescript(compatible_sql("anikori_airlinedroptable.sql"))
    assert not db.execute("SELECT name FROM sqlite_master WHERE type = 'table'").fetchall()
    print("PASS: schema, seed counts, foreign keys, cleanup")
