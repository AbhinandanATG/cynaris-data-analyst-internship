-- =============================================================================
-- Cynaris Solutions — Data Analyst Internship
-- Week 1, Day 4: SQL Subqueries & CTEs
-- Deliverable: queries_day4.sql
-- Coverage: Non-correlated subquery, correlated subquery, nested subquery
--           rewritten as a CTE (WITH), chaining 2 CTEs, and EXISTS vs IN
-- Compatible with SQLite 3.8.3+ (tested on SQLite 3.53.4)
-- =============================================================================

-- Query 1: Non-correlated subquery
-- Finds all non-cancelled orders whose gross order value exceeds the overall average order value.
SELECT
    order_totals.order_id,
    order_totals.order_date,
    order_totals.shipping_city,
    order_totals.gross_order_value
FROM (
    SELECT
        o.order_id,
        o.order_date,
        o.shipping_city,
        ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_order_value
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.order_id, o.order_date, o.shipping_city
) AS order_totals
WHERE order_totals.gross_order_value > (
    SELECT AVG(sub.order_value)
    FROM (
        SELECT SUM(oi2.quantity * oi2.unit_price_at_sale) AS order_value
        FROM orders AS o2
        INNER JOIN order_items AS oi2
            ON o2.order_id = oi2.order_id
        WHERE o2.status != 'Cancelled'
        GROUP BY o2.order_id
    ) AS sub
)
ORDER BY order_totals.gross_order_value DESC;

-- Query 2: Correlated subquery
-- Finds the top-performing sales representative (highest total revenue) within each region.
-- The inner subquery references the outer row's region_id (correlation).
SELECT
    r.region_name,
    e.employee_id,
    e.full_name AS top_sales_rep,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS rep_revenue
FROM employees AS e
INNER JOIN regions AS r
    ON e.region_id = r.region_id
INNER JOIN orders AS o
    ON e.employee_id = o.employee_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY r.region_id, r.region_name, e.employee_id, e.full_name
HAVING SUM(oi.quantity * oi.unit_price_at_sale) = (
    SELECT MAX(regional_totals.total_rev)
    FROM (
        SELECT
            e2.employee_id,
            SUM(oi2.quantity * oi2.unit_price_at_sale) AS total_rev
        FROM employees AS e2
        INNER JOIN orders AS o2
            ON e2.employee_id = o2.employee_id
        INNER JOIN order_items AS oi2
            ON o2.order_id = oi2.order_id
        WHERE o2.status != 'Cancelled'
          AND e2.region_id = r.region_id
        GROUP BY e2.employee_id
    ) AS regional_totals
)
ORDER BY rep_revenue DESC;

-- Query 3: Rewriting Query 1's nested subquery as a clean CTE (WITH clause)
-- Same business question (above-average orders), much easier to read and maintain.
WITH order_totals AS (
    SELECT
        o.order_id,
        o.order_date,
        o.shipping_city,
        ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_order_value
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.order_id, o.order_date, o.shipping_city
)
SELECT
    order_id,
    order_date,
    shipping_city,
    gross_order_value
FROM order_totals
WHERE gross_order_value > (SELECT AVG(gross_order_value) FROM order_totals)
ORDER BY gross_order_value DESC;

-- Query 4: Chaining 2 CTEs in a single query
-- CTE 1 computes order-level net revenue; CTE 2 rolls it up per customer;
-- the final SELECT ranks customers above the average customer net spend.
WITH order_net_revenue AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price_at_sale * (1 - COALESCE(o.discount_pct, 0) / 100.0)) AS net_order_value
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
      AND o.customer_id IS NOT NULL
    GROUP BY o.order_id, o.customer_id, o.order_date
),
customer_summary AS (
    SELECT
        c.customer_id,
        c.full_name AS customer_name,
        c.segment,
        COUNT(onr.order_id) AS order_count,
        ROUND(SUM(onr.net_order_value), 2) AS total_net_spend,
        ROUND(AVG(onr.net_order_value), 2) AS avg_order_spend
    FROM customers AS c
    INNER JOIN order_net_revenue AS onr
        ON c.customer_id = onr.customer_id
    GROUP BY c.customer_id, c.full_name, c.segment
)
SELECT
    customer_id,
    customer_name,
    segment,
    order_count,
    total_net_spend,
    avg_order_spend,
    CASE
        WHEN total_net_spend >= (SELECT AVG(total_net_spend) FROM customer_summary)
        THEN 'Above Average'
        ELSE 'Below Average'
    END AS spend_tier
FROM customer_summary
ORDER BY total_net_spend DESC;

-- Query 5: EXISTS (correlated) — Customers who have at least one Completed order
-- Demonstrates EXISTS, which stops scanning as soon as the first matching row is found.
SELECT
    c.customer_id,
    c.full_name AS customer_name,
    c.city,
    c.segment
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
      AND o.status = 'Completed'
)
ORDER BY c.customer_id;

-- Query 6: IN (non-correlated) — Same result for comparison with EXISTS
-- Note: prefer NOT EXISTS over NOT IN whenever the subquery column can contain NULLs.
SELECT
    c.customer_id,
    c.full_name AS customer_name,
    c.city,
    c.segment
FROM customers AS c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders AS o
    WHERE o.status = 'Completed'
      AND o.customer_id IS NOT NULL
)
ORDER BY c.customer_id;
