"""Execute and verify Week 1 Day 1 & Day 2 SQL scripts and export Day 1 CSV."""

import csv
import re
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DB_PATH = ROOT / "sample_sales.db"
DAY1_SQL = ROOT / "week-1" / "day-1" / "queries_day1.sql"
DAY2_SQL = ROOT / "week-1" / "day-2" / "queries_day2.sql"
DAY3_SQL = ROOT / "week-1" / "day-3" / "queries_day3.sql"
DAY4_SQL = ROOT / "week-1" / "day-4" / "queries_day4.sql"
DAY1_CSV = ROOT / "week-1" / "day-1" / "sales_export_day1.csv"


def split_queries(sql_text: str) -> list[tuple[str, str]]:
    """Split a SQL script into (label, query) pairs based on '-- Query N:' headers."""
    pattern = re.compile(r"(--\s*Query\s+\d+[^\n]*)", re.IGNORECASE)
    parts = pattern.split(sql_text)
    queries: list[tuple[str, str]] = []
    for i in range(1, len(parts), 2):
        label = parts[i].strip().lstrip("- ").strip()
        body = parts[i + 1].strip()
        # Strip SQL line comments before splitting on semicolons (comments may contain ';')
        cleaned_lines = [
            line for line in body.splitlines() if not line.strip().startswith("--")
        ]
        cleaned_body = "\n".join(cleaned_lines).strip()
        statements = [s.strip() for s in cleaned_body.split(";") if s.strip()]
        if statements:
            queries.append((label, statements[0]))
    return queries


def run_suite(conn: sqlite3.Connection, sql_path: Path, export_query_index: int | None = None) -> None:
    print(f"\n{'=' * 72}")
    print(f"Running {sql_path.relative_to(ROOT)}")
    print(f"{'=' * 72}")
    queries = split_queries(sql_path.read_text(encoding="utf-8"))
    assert queries, f"No queries parsed from {sql_path}"

    for idx, (label, stmt) in enumerate(queries, start=1):
        cur = conn.execute(stmt)
        headers = [desc[0] for desc in cur.description]
        rows = cur.fetchall()
        print(f"\n[{idx}] {label}")
        print(f"    Columns: {headers}")
        print(f"    Rows returned: {len(rows)}")
        for row in rows[:3]:
            print(f"    Sample: {row}")
        if len(rows) > 3:
            print(f"    ... ({len(rows) - 3} more rows)")

        if export_query_index == idx:
            DAY1_CSV.parent.mkdir(parents=True, exist_ok=True)
            with DAY1_CSV.open("w", newline="", encoding="utf-8") as f:
                writer = csv.writer(f)
                writer.writerow(headers)
                writer.writerows(rows)
            print(f"    --> Exported {len(rows)} rows to {DAY1_CSV.relative_to(ROOT)}")


def main() -> None:
    if not DB_PATH.exists():
        raise FileNotFoundError(f"{DB_PATH} not found. Run setup_db.py first.")

    with sqlite3.connect(DB_PATH) as conn:
        run_suite(conn, DAY1_SQL, export_query_index=10)
        run_suite(conn, DAY2_SQL)
        run_suite(conn, DAY3_SQL)
        run_suite(conn, DAY4_SQL)

    print("\nAll Week 1 Days 1-4 SQL queries executed successfully!")


if __name__ == "__main__":
    main()
