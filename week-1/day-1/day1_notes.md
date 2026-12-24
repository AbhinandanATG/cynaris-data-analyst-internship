# Week 1, Day 1 — SQL Fundamentals (`SELECT`, `FROM`, `WHERE`)

**Lesson URL:** `https://cynarissolutions.com/candidate/learn/lesson/368`  
**Branch:** `feature/week-1-day-1`  
**Commit Message:** `feat: sql-fundamentals week-1-day-1 complete`

## Deliverables Included
- `queries_day1.sql` — 10 verified `SELECT` queries executed on `sample_sales.db` covering `ORDER BY`, `LIMIT`, comparison operators, `AND`, `OR`, `NOT`, `LIKE`, `IN`, `BETWEEN`, `IS NULL`, and `IS NOT NULL`.
- `sales_export_day1.csv` — CSV export of Query 10 (6 fulfilled discounted orders between Sep–Dec 2026).

## Verification Summary (`python verify_queries.py`)
| # | Focus | Rows Returned |
|---|-------|---------------|
| 1 | `SELECT`, `FROM`, `ORDER BY`, `LIMIT` | 5 |
| 2 | `WHERE` comparison (`=`, `>=`) | 5 |
| 3 | `WHERE` with `AND` | 2 |
| 4 | `WHERE` with `OR` + parentheses precedence | 4 |
| 5 | `WHERE` with `NOT` | 9 |
| 6 | `WHERE` with `LIKE` wildcards | 2 |
| 7 | `WHERE` with `IN` | 7 |
| 8 | `WHERE` with `BETWEEN` | 6 |
| 9 | `WHERE` with `IS NULL` | 4 |
| 10 | Export query (`sales_export_day1.csv`) | 6 |

## CIA Insights

### Prompt: *"What are the most common SQL mistakes junior data analysts make?"*
1. **Using `SELECT *` in production queries** — Wastes database resources, slows queries, and breaks maintainability when schemas change. Explicitly list needed columns instead.
2. **Forgetting `WHERE` clauses before joining** — Joining large tables unfiltered processes unnecessary rows. Filter early in CTEs/subqueries or join conditions.
3. **Confusing `WHERE` and `HAVING`** — `WHERE` filters individual rows *before* aggregation; `HAVING` filters grouped results *after* `GROUP BY`.
4. **Ignoring `DISTINCT` when needed** — Duplicate rows distort counts and averages. Validate with `COUNT(*)` vs. `COUNT(DISTINCT col)`.
5. **Misusing `NULL` values** — Comparing with `= NULL` or `!= NULL` evaluates to `UNKNOWN`/false and drops rows. Use `IS NULL` / `IS NOT NULL` (and `COALESCE`).

*(Note: CIA Chat's server-side response truncated mid-point #5; all 5 points were captured.)*

### Research Prompt: *"What SQL concepts do data analyst job descriptions require most often?"*
- **Core must-haves:** Joins (`INNER`, `LEFT`, `RIGHT`, `FULL`), `GROUP BY` + aggregates (`SUM`, `AVG`, `COUNT`, `MIN`, `MAX`), `WHERE` vs. `HAVING`.
- **Differentiators:** Window functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`, `LAG`, `LEAD`), subqueries, and CTEs (`WITH ... AS`).
- **Real-world nuances:** `NULL` handling (`IS NULL`, `COALESCE`) and date/time functions (`YEAR`, `MONTH`, `DAY`, `DATEDIFF`).

### Career Research (`"SQL Fundamentals"`)
> Note: `/candidate/cia` does not include a separate `Career` tab (only `Search`, `Chat`, `Code`, `Cowork`, `Learn`, `Simulate`, `Interview`; `/candidate/cia/career` returns HTTP 404). Searched `"SQL Fundamentals"` in **CIA Search** (returned a technical overview with 6 web sources) and queried **CIA Chat** for associated roles & skills:
- **Data Analyst:** Uses SQL 40–60% of the time for extraction/cleaning before Python or Excel.
- **BI Developer:** Builds Power BI/Tableau models and star schemas; relies heavily on joins and performance tuning.
- **Data Engineer (Entry Level):** Works with Snowflake/Redshift/BigQuery using transformations, indexing, and partitioning.
- **Data Scientist:** Extracts clean datasets and engineers features before Pandas modeling.
- **Product Analyst:** Analyzes user funnels and event tables using metric aggregation and joins.

## Viva Questions & Answers

1. **What is the logical execution order of SQL clauses (`SELECT` vs. `WHERE`)?**  
   `FROM` / `JOIN` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `DISTINCT` → `ORDER BY` → `LIMIT`. Because `WHERE` executes before `SELECT`, you cannot filter on a column alias defined in `SELECT`.
2. **What is the difference between `=` and `LIKE` in `WHERE`?**  
   `=` checks exact equality. `LIKE` performs pattern matching using wildcards (`%` for zero or more characters, `_` for a single character).
3. **How does `IS NULL` differ from `= NULL`?**  
   In SQL three-valued logic, `NULL` represents an unknown value, so `col = NULL` evaluates to `UNKNOWN` (never `TRUE`). `IS NULL` explicitly tests for missing values.

## Ready-to-Paste PR Description

```markdown
## Summary
Completed Week 1 Day 1 SQL Fundamentals tasks (`SELECT`, `FROM`, `WHERE`).

## Deliverables
- `week-1/day-1/queries_day1.sql`: 10 verified SELECT queries covering `AND`, `OR`, `NOT`, `LIKE`, `IN`, `BETWEEN`, `IS NULL`, and `IS NOT NULL`
- `week-1/day-1/sales_export_day1.csv`: CSV export of Query 10 (6 rows)
- `week-1/day-1/day1_notes.md`: CIA insights, career skill research, and viva Q&A

## Verification
- Tested all 10 queries against `sample_sales.db` via `python verify_queries.py` (SQLite 3.53.4) — all passed.
```
