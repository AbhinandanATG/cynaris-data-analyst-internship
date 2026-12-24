-- =============================================================================
-- Cynaris Solutions — Data Analyst Internship
-- Week 1, Day 2: SQL Joins — Combining Tables
-- Deliverable: queries_day2.sql
-- Coverage: INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN,
--           duplicate-row diagnosis & fix, self-join, table aliases
-- Compatible with SQLite 3.39+ (tested on SQLite 3.53.4)
-- =============================================================================

-- Query 1: INNER JOIN with table aliases
-- Returns only orders that have a matching customer record (excludes walk-in order 1012).
SELECT
    o.order_id,
    o.order_date,
    c.full_name AS customer_name,
    c.segment,
    e.full_name AS sales_rep,
    o.status
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN employees AS e
    ON o.employee_id = e.employee_id
ORDER BY o.order_id;

-- Query 2: LEFT JOIN
-- Returns ALL customers, including those who have placed zero orders (Arjun Verma, Priya Menon).
SELECT
    c.customer_id,
    c.full_name AS customer_name,
    c.segment,
    o.order_id,
    o.order_date,
    o.status
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;

-- Query 3: RIGHT JOIN
-- Returns ALL orders, including walk-in order 1012 which has customer_id = NULL.
SELECT
    c.customer_id,
    c.full_name AS customer_name,
    o.order_id,
    o.order_date,
    o.shipping_city,
    o.status
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- Query 4: FULL OUTER JOIN
-- Returns ALL customers AND ALL orders — unmatched rows appear on both sides
-- (customers 109 & 110 with NULL order_id; order 1012 with NULL customer_name).
SELECT
    c.customer_id,
    c.full_name AS customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY COALESCE(c.customer_id, 9999), COALESCE(o.order_id, 9999);

-- Query 5: Demonstrating duplicate rows caused by a 1-to-many JOIN (BEFORE FIX)
-- Because each order has multiple rows in order_items, joining orders directly to
-- order_items repeats order_id (e.g., order 1003 appears 3 times), inflating naive row counts.
SELECT
    o.order_id,
    o.order_date,
    o.status,
    oi.order_item_id,
    oi.product_id,
    oi.quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.order_id IN (1001, 1003, 1006)
ORDER BY o.order_id, oi.order_item_id;

-- Query 6: FIX #1 for duplicate JOIN rows — GROUP BY + aggregation
-- Collapses line items back to one row per order while accurately computing total units and revenue.
SELECT
    o.order_id,
    o.order_date,
    o.status,
    COUNT(DISTINCT oi.product_id) AS distinct_products,
    SUM(oi.quantity) AS total_units,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_order_value
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.status
ORDER BY o.order_id;

-- Query 7: FIX #2 for duplicate JOIN rows — DISTINCT when you only need unique order/customer pairs
-- Prevents duplicate customer-product entries if a customer bought the same product across orders.
SELECT DISTINCT
    c.customer_id,
    c.full_name AS customer_name,
    p.product_name,
    p.category
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
ORDER BY c.customer_id, p.product_name;

-- Query 8: Self-JOIN on employees
-- Pairs each employee with their direct manager from the same table.
-- LEFT JOIN keeps the top-level executive (Kavita Rao, manager_id IS NULL).
SELECT
    e.employee_id,
    e.full_name AS employee_name,
    e.role AS employee_role,
    COALESCE(m.full_name, 'Top-level (No Manager)') AS manager_name,
    m.role AS manager_role
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id;

-- Query 9: Multi-table reporting query with clear aliases
-- Summarizes gross & net revenue (after order discount) by customer segment and region.
SELECT
    r.region_name,
    c.segment,
    COUNT(DISTINCT o.order_id) AS order_count,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price_at_sale * (1 - COALESCE(o.discount_pct, 0) / 100.0)),
        2
    ) AS net_revenue
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN regions AS r
    ON c.region_id = r.region_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY r.region_name, c.segment
ORDER BY net_revenue DESC;

-- Query 10: Anti-JOIN pattern (LEFT JOIN + WHERE ... IS NULL)
-- Finds catalog products that have never been sold in any order.
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.unit_price,
    p.is_active
FROM products AS p
LEFT JOIN order_items AS oi
    ON p.product_id = oi.product_id
WHERE oi.order_item_id IS NULL
ORDER BY p.product_id;
