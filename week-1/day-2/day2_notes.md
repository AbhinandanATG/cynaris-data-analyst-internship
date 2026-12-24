# Week 1, Day 2 — SQL Joins — Combining Tables

**Lesson URL:** `https://cynarissolutions.com/candidate/learn/lesson/369`  
**Branch:** `feature/week-1-day-2`  
**Commit Message:** `feat: sql-joins week-1-day-2 complete`

## Deliverables Included
- `queries_day2.sql` — 10 verified queries executed on `sample_sales.db` demonstrating:
  - `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and `FULL OUTER JOIN`
  - Duplicate-row diagnosis (1-to-many `orders` → `order_items`) and two fixes (`GROUP BY` + `COUNT(DISTINCT ...)`, and `DISTINCT`)
  - Self-join (`employees` → manager hierarchy)
  - Consistent table aliases throughout
  - Multi-table revenue report and anti-join for unsold products

## Verification Summary (`python verify_queries.py`)
| # | Query Type | Rows Returned | Key Observation |
|---|------------|---------------|-----------------|
| 1 | `INNER JOIN` | 11 | Excludes walk-in order `1012` and customers `109`/`110` |
| 2 | `LEFT JOIN` | 13 | Keeps customers `109` & `110` with `NULL` order fields |
| 3 | `RIGHT JOIN` | 12 | Keeps walk-in order `1012` with `NULL` customer fields |
| 4 | `FULL OUTER JOIN` | 14 | Keeps unmatched rows on **both** sides |
| 5 | Duplicate demo (before fix) | 7 | Just 3 orders (`1001`, `1003`, `1006`) repeat into 7 rows |
| 6 | Fix #1 (`GROUP BY` + agg) | 12 | Restores 1 row per order with accurate units & revenue |
| 7 | Fix #2 (`DISTINCT`) | 19 | Unique customer–product combinations |
| 8 | Self-join (`employees`) | 8 | Pairs every employee with manager; keeps VP (`Kavita Rao`) |
| 9 | Multi-table revenue report | 6 | Gross & net revenue by region and segment |
| 10 | Anti-join (`WHERE ... IS NULL`) | 3 | Identifies unsold products (`207`, `209`, `210`) |

## CIA Insights

### Prompt: *"Explain the difference between LEFT JOIN and INNER JOIN with a business reporting example"*
- **`INNER JOIN`** returns only rows that match in **both** tables (excludes unmatched records).
- **`LEFT JOIN`** returns **all** rows from the left table plus matching rows from the right table (`NULL` when unmatched).
- **Business reporting example (`Customers` + `Orders`):**
  - *Scenario A (`INNER JOIN`) — Active/Revenue Report:* Lists only customers with at least one purchase. Best for revenue totals and active buyer lists.
  - *Scenario B (`LEFT JOIN`) — Churn / Win-Back Report:* Keeps every registered customer, labeling those with `o.order_id IS NULL` as `'No Purchase'` so marketing can run win-back campaigns.

### Research Prompt: *"How does JOIN order affect SQL query performance?"*
- In modern cost-based optimizers (PostgreSQL, MySQL InnoDB, SQL Server, Oracle), written `JOIN` order rarely dictates speed because the optimizer reorders tables using statistics (row counts, selectivity, histograms, indexes).
- Practical takeaways:
  - Keep table statistics updated (`ANALYZE`, `UPDATE STATISTICS`) and index join keys.
  - Avoid accidental Cartesian products (always specify `ON` conditions).
  - Filter early and place optional tables on the right side of `LEFT JOIN`.
  - Check actual execution plans with `EXPLAIN` / `EXPLAIN ANALYZE`.

### Career Research (`"SQL Joins"`)
> Note: `/candidate/cia` does not include a separate `Career` tab (`/candidate/cia/career` returns HTTP 404). Searched `"SQL Joins"` in **CIA Search** (returned a technical overview covering `INNER`, `LEFT`, `RIGHT`, `FULL OUTER`, `CROSS`, `NATURAL`, and `SELF` joins with 6 web sources) and queried **CIA Chat** for associated roles & skills (Data Analyst, BI Developer, Entry-Level Data Engineer, Data Scientist, Product Analyst).

## Viva Questions & Answers

1. **When would you use `LEFT JOIN` vs. `INNER JOIN`?**  
   Use `INNER JOIN` when you only want matching records (e.g., orders linked to valid customers for revenue reporting). Use `LEFT JOIN` when you must preserve all records from the primary table even if no match exists (e.g., all customers including non-buyers, or detecting missing records via anti-join).
2. **What causes duplicate rows in JOIN results?**  
   One-to-many or many-to-many relationships where a single key in one table matches multiple rows in the other (e.g., one `order_id` joining to multiple `order_items`), or accidentally omitting/weakening join conditions.
3. **What is a self-join and when is it useful?**  
   A join where a table is joined to itself using two different aliases. It is ideal for hierarchical or comparative data in the same table, such as mapping employees to their managers (`employees e LEFT JOIN employees m ON e.manager_id = m.employee_id`).

## Ready-to-Paste PR Description

```markdown
## Summary
Completed Week 1 Day 2 SQL Joins tasks (`INNER`, `LEFT`, `RIGHT`, `FULL OUTER JOIN`, duplicate-row fix, self-join, table aliases).

## Deliverables
- `week-1/day-2/queries_day2.sql`: 10 verified queries demonstrating all 4 JOIN types, duplicate-row diagnosis & fixes, self-join, multi-table revenue reporting, and anti-join
- `week-1/day-2/day2_notes.md`: CIA insights, JOIN performance notes, career research, and viva Q&A

## Verification
- Tested all 10 queries against `sample_sales.db` via `python verify_queries.py` (SQLite 3.53.4) — all passed.
```
