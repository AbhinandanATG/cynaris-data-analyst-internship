# Week 1, Day 3 — SQL Aggregations (`GROUP BY` & `HAVING`)

**Lesson URL:** `https://cynarissolutions.com/candidate/learn/lesson/370`  
**Branch:** `feature/week-1-day-3`  
**Commit Message:** `feat: sql-aggregations week-1-day-3 complete`

## Deliverables Included
- `queries_day3.sql` — 8 aggregate queries (`COUNT`, `SUM`, `AVG`, `MAX`, `MIN`) grouping by **region**, **category**, **month**, **segment**, **product**, **sales rep**, and **customer** with `HAVING` filters, plus Query 9 using the window function `SUM() OVER()`.

## Viva Questions & Answers

1. **What is the difference between `WHERE` and `HAVING`?**  
   `WHERE` filters individual rows *before* grouping/aggregation occurs. `HAVING` filters grouped summary rows *after* `GROUP BY` and aggregate functions are computed.
2. **Can you use aggregate functions in a `WHERE` clause?**  
   No. Because `WHERE` runs before `GROUP BY`, aggregates like `SUM()` or `COUNT()` are not yet computed—use `HAVING` instead (or wrap the aggregation in a subquery/CTE).
3. **What is a window function and how does it differ from `GROUP BY`?**  
   A window function (e.g., `SUM(x) OVER (ORDER BY month)`) calculates an aggregate across a set of related rows *without collapsing rows*—every original row remains visible with the window calculation attached. `GROUP BY` collapses rows into one row per group.

## Ready-to-Paste PR Description

```markdown
## Summary
Completed Week 1 Day 3 SQL Aggregations tasks (`GROUP BY`, `HAVING`, and `SUM() OVER()`).

## Deliverables
- `week-1/day-3/queries_day3.sql`: 8 aggregate queries using `COUNT`, `SUM`, `AVG`, `MAX`, `MIN` grouped by region, category, month, segment, product, sales rep, and customer, plus `HAVING` filters and a running-total window function (`SUM() OVER()`)
- `week-1/day-3/day3_notes.md`: Viva Q&A and PR checklist

## Verification
- Tested all 9 queries against `sample_sales.db` via `python verify_queries.py` (SQLite 3.53.4) — all passed.
```
