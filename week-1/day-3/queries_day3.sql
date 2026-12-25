-- =============================================================================
-- Cynaris Solutions — Data Analyst Internship
-- Week 1, Day 3: SQL Aggregations — GROUP BY & HAVING
-- Deliverable: queries_day3.sql (8 aggregate queries + window functions)
-- Coverage: COUNT, SUM, AVG, MAX, MIN, GROUP BY (region, category, month),
--           HAVING, and SUM() OVER() window function
-- Compatible with SQLite 3.25+ (tested on SQLite 3.53.4)
-- =============================================================================

-- Query 1: Overall KPI snapshot using COUNT, SUM, AVG, MAX, and MIN
-- Summarizes total non-cancelled order items, units sold, and revenue statistics.
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(oi.order_item_id) AS total_line_items,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS total_gross_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price_at_sale), 2) AS avg_line_item_value,
    ROUND(MAX(oi.quantity * oi.unit_price_at_sale), 2) AS max_line_item_value,
    ROUND(MIN(oi.quantity * oi.unit_price_at_sale), 2) AS min_line_item_value
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled';

-- Query 2: GROUP BY region (using customer region, falling back to employee region for walk-ins)
-- Shows order volume, units sold, gross revenue, and average line-item value per region.
SELECT
    COALESCE(rc.region_name, re.region_name) AS region_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.quantity) AS total_units,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price_at_sale), 2) AS avg_line_value
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id
LEFT JOIN regions AS rc
    ON c.region_id = rc.region_id
LEFT JOIN employees AS e
    ON o.employee_id = e.employee_id
LEFT JOIN regions AS re
    ON e.region_id = re.region_id
WHERE o.status != 'Cancelled'
GROUP BY COALESCE(rc.region_name, re.region_name)
ORDER BY gross_revenue DESC;

-- Query 3: GROUP BY product category
-- Compares unit demand and price range (MIN, AVG, MAX) across catalog categories.
SELECT
    p.category,
    COUNT(DISTINCT p.product_id) AS distinct_products_sold,
    SUM(oi.quantity) AS total_units,
    ROUND(MIN(oi.unit_price_at_sale), 2) AS min_unit_price,
    ROUND(AVG(oi.unit_price_at_sale), 2) AS avg_unit_price,
    ROUND(MAX(oi.unit_price_at_sale), 2) AS max_unit_price,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS category_revenue
FROM order_items AS oi
INNER JOIN orders AS o
    ON oi.order_id = o.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id
WHERE o.status != 'Cancelled'
GROUP BY p.category
ORDER BY category_revenue DESC;

-- Query 4: GROUP BY month
-- Tracks monthly orders, units, and gross vs. net revenue across Sep–Dec 2026.
SELECT
    SUBSTR(o.order_date, 1, 7) AS order_month,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.quantity) AS total_units,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price_at_sale * (1 - COALESCE(o.discount_pct, 0) / 100.0)),
        2
    ) AS net_revenue
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY SUBSTR(o.order_date, 1, 7)
ORDER BY order_month;

-- Query 5: GROUP BY customer segment with HAVING filter
-- Keeps only customer segments generating more than 20,000 in gross revenue.
SELECT
    c.segment,
    COUNT(DISTINCT c.customer_id) AS active_customers,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price_at_sale), 2) AS avg_line_value
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.segment
HAVING SUM(oi.quantity * oi.unit_price_at_sale) > 20000
ORDER BY gross_revenue DESC;

-- Query 6: GROUP BY product with HAVING (multiple conditions)
-- Identifies high-demand products sold in at least 2 distinct orders and >= 4 total units.
SELECT
    p.product_id,
    p.product_name,
    p.category,
    COUNT(DISTINCT oi.order_id) AS order_appearances,
    SUM(oi.quantity) AS total_units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS total_revenue
FROM products AS p
INNER JOIN order_items AS oi
    ON p.product_id = oi.product_id
INNER JOIN orders AS o
    ON oi.order_id = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name, p.category
HAVING COUNT(DISTINCT oi.order_id) >= 2
   AND SUM(oi.quantity) >= 4
ORDER BY total_revenue DESC;

-- Query 7: Sales rep performance (GROUP BY employee with MIN/MAX/AVG/COUNT)
-- Evaluates non-cancelled order counts and revenue handled by each sales representative.
SELECT
    e.employee_id,
    e.full_name AS sales_rep,
    COUNT(DISTINCT o.order_id) AS orders_handled,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS gross_revenue,
    ROUND(AVG(oi.quantity * oi.unit_price_at_sale), 2) AS avg_line_value
FROM employees AS e
INNER JOIN orders AS o
    ON e.employee_id = o.employee_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY e.employee_id, e.full_name
ORDER BY gross_revenue DESC;

-- Query 8: Repeat-buyer check with GROUP BY & HAVING
-- Finds customers who placed 2 or more non-cancelled orders and their first/latest order dates.
SELECT
    c.customer_id,
    c.full_name AS customer_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS latest_order_date,
    ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS lifetime_spend
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.full_name
HAVING COUNT(DISTINCT o.order_id) >= 2
ORDER BY lifetime_spend DESC;

-- Query 9: Window function — running total & share of total using SUM() OVER()
-- Keeps one row per month while calculating cumulative YTD revenue and percent share.
SELECT
    order_month,
    monthly_revenue,
    ROUND(
        SUM(monthly_revenue) OVER (
            ORDER BY order_month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS running_total_revenue,
    ROUND(
        100.0 * monthly_revenue / SUM(monthly_revenue) OVER (),
        2
    ) AS pct_of_total_revenue
FROM (
    SELECT
        SUBSTR(o.order_date, 1, 7) AS order_month,
        ROUND(SUM(oi.quantity * oi.unit_price_at_sale), 2) AS monthly_revenue
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY SUBSTR(o.order_date, 1, 7)
) AS monthly_sales
ORDER BY order_month;
