# Week 1, Day 4 — SQL Subqueries & CTEs

**Lesson URL:** `https://cynarissolutions.com/candidate/learn/lesson/371`  
**Branch:** `feature/week-1-day-4`  
**Commit Message:** `feat: sql-cte week-1-day-4 complete`

## Deliverables Included
- `queries_day4.sql` — 6 verified queries covering:
  1. Non-correlated subquery (above-average orders)
  2. Correlated subquery (top sales representative per region)
  3. Nested subquery rewritten as a CTE (`WITH order_totals AS (...)`)
  4. Two chained CTEs (`order_net_revenue` → `customer_summary`)
  5. `EXISTS` vs. `IN` comparison queries

## Viva Questions & Answers

1. **What is the difference between a correlated and non-correlated subquery?**  
   A **non-correlated subquery** runs independently once and passes its result to the outer query. A **correlated subquery** references a column from the outer query, so logically it evaluates per outer row.
2. **What does the `WITH` clause do in SQL?**  
   `WITH` defines a **Common Table Expression (CTE)**—a temporary, named result set scoped to that single SQL statement. CTEs break complex nested logic into readable, reusable steps.
3. **What is the difference between `EXISTS` and `IN`?**  
   `EXISTS` checks whether at least one matching row exists (short-circuiting on the first match) and handles `NULL` safely—especially critical for `NOT EXISTS` vs. `NOT IN`. `IN` compares a value against a returned list of values, and `NOT IN` returns no rows if the subquery contains any `NULL`.

## Ready-to-Paste PR Description

```markdown
## Summary
Completed Week 1 Day 4 SQL Subqueries & CTEs tasks.

## Deliverables
- `week-1/day-4/queries_day4.sql`: Non-correlated subquery, correlated subquery (top performer per region), CTE rewrite, 2 chained CTEs, and `EXISTS` vs. `IN` comparison
- `week-1/day-4/day4_notes.md`: Viva Q&A and PR checklist

## Verification
- Tested all 6 queries against `sample_sales.db` via `python verify_queries.py` (SQLite 3.53.4) — all passed.
```
