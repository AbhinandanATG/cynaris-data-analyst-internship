-- =============================================================================
-- Cynaris Solutions — Data Analyst Internship
-- Week 1, Day 1: SQL Fundamentals — SELECT, FROM, WHERE
-- Deliverable: queries_day1.sql (10 working queries on sample_sales.db)
-- Coverage: SELECT, FROM, WHERE, AND, OR, NOT, LIKE, IN, BETWEEN, IS NULL
-- =============================================================================

-- Query 1: Basic SELECT, FROM, ORDER BY, and LIMIT
-- Retrieve the 5 highest-priced products in the catalog.
SELECT
    product_id,
    product_name,
    category,
    unit_price
FROM products
ORDER BY unit_price DESC
LIMIT 5;

-- Query 2: WHERE with comparison operator
-- Find all completed orders placed from October 2026 onward.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    shipping_city
FROM orders
WHERE status = 'Completed'
  AND order_date >= '2026-10-01'
ORDER BY order_date;

-- Query 3: WHERE with AND
-- Identify active Software or high-priced Hardware products costing above 4,000.
SELECT
    product_id,
    product_name,
    category,
    unit_price,
    supplier_name
FROM products
WHERE is_active = 1
  AND category = 'Hardware'
  AND unit_price > 4000;

-- Query 4: WHERE with OR (using parentheses for operator precedence)
-- Retrieve Enterprise or SMB customers who signed up in the first quarter of 2026.
SELECT
    customer_id,
    full_name,
    city,
    segment,
    signup_date
FROM customers
WHERE (segment = 'Enterprise' OR segment = 'SMB')
  AND signup_date <= '2026-03-31'
ORDER BY signup_date;

-- Query 5: WHERE with NOT
-- List all orders that are neither Cancelled nor Pending.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    shipping_city
FROM orders
WHERE NOT (status = 'Cancelled' OR status = 'Pending')
ORDER BY order_id;

-- Query 6: WHERE with LIKE wildcards (% and _)
-- Find customers whose email ends with '@example.com' and whose city starts with 'B' or 'M'.
SELECT
    customer_id,
    full_name,
    email,
    city,
    segment
FROM customers
WHERE email LIKE '%@example.com'
  AND (city LIKE 'B%' OR city LIKE 'M%')
ORDER BY full_name;

-- Query 7: WHERE with IN
-- Select all orders shipped to major South & West hub cities.
SELECT
    order_id,
    customer_id,
    shipping_city,
    order_date,
    status
FROM orders
WHERE shipping_city IN ('Bengaluru', 'Mumbai', 'Chennai', 'Kochi')
ORDER BY shipping_city, order_date;

-- Query 8: WHERE with BETWEEN (inclusive range)
-- Find products priced between 3,000 and 10,000 inclusive.
SELECT
    product_id,
    product_name,
    category,
    unit_price
FROM products
WHERE unit_price BETWEEN 3000 AND 10000
ORDER BY unit_price;

-- Query 9: WHERE with IS NULL
-- Flag customers missing an email address or referral code for CRM cleanup.
SELECT
    customer_id,
    full_name,
    email,
    referral_code,
    city
FROM customers
WHERE email IS NULL
   OR referral_code IS NULL
ORDER BY customer_id;

-- Query 10: Export query (saved to sales_export_day1.csv)
-- Filter fulfilled (Completed or Shipped) orders with a non-null discount between September and December 2026.
SELECT
    order_id,
    customer_id,
    order_date,
    status,
    shipping_city,
    discount_pct,
    notes
FROM orders
WHERE status IN ('Completed', 'Shipped')
  AND order_date BETWEEN '2026-09-01' AND '2026-12-31'
  AND discount_pct IS NOT NULL
  AND discount_pct > 0
  AND NOT (notes LIKE '%cancel%')
ORDER BY order_date, order_id;
