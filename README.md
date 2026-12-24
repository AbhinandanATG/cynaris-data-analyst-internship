# Cynaris Solutions — Data Analyst Internship

**Candidate:** Abinandan SP (`CND-02182`)  
**Internship ID:** `INT-03025`  
**Track:** Data Analyst Intern (3-Month Programme)  
**Scope in this repo:** Week 1 — Day 1 & Day 2 Deliverables

## Repository Structure

```text
cynaris-data-analyst-internship/
├── .gitignore
├── README.md
├── setup_db.py                  # Builds the sample SQLite sales database (sample_sales.db)
├── verify_queries.py            # Runs & verifies Day 1 and Day 2 SQL scripts, exports Day 1 CSV
└── week-1/
    ├── day-1/
    │   ├── queries_day1.sql     # 10 SELECT/WHERE queries (AND, OR, NOT, LIKE, IN, BETWEEN, IS NULL)
    │   ├── sales_export_day1.csv# Exported result set from Query 10
    │   └── day1_notes.md        # CIA insights, Career research, Viva Q&A
    └── day-2/
        ├── queries_day2.sql     # INNER, LEFT, RIGHT, FULL OUTER JOIN, duplicate fix, self-join
        └── day2_notes.md        # CIA insights, Career research, Viva Q&A
```

## Sample Sales Database Schema

- **`regions`**: `region_id`, `region_name`, `country`
- **`customers`**: `customer_id`, `full_name`, `email` (nullable), `city`, `region_id`, `segment`, `signup_date`, `referral_code` (nullable)
- **`employees`**: `employee_id`, `full_name`, `role`, `manager_id` (self-referencing FK), `region_id`, `hire_date`
- **`products`**: `product_id`, `product_name`, `category`, `unit_price`, `supplier_name`, `is_active`
- **`orders`**: `order_id`, `customer_id` (nullable for walk-in guest orders), `employee_id`, `order_date`, `status`, `shipping_city`, `discount_pct` (nullable), `notes` (nullable)
- **`order_items`**: `order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price_at_sale`

The dataset intentionally includes:
- `NULL` values (`email`, `referral_code`, `discount_pct`, `notes`, `customer_id` on walk-in orders) for `IS NULL`, `RIGHT JOIN`, and `FULL OUTER JOIN`.
- Customers with zero orders so `LEFT JOIN` and `FULL OUTER JOIN` differ visibly from `INNER JOIN`.
- Multiple line items per order in `order_items` so joining `orders` and `order_items` demonstrates duplicate order rows and how to fix them.
- A reporting hierarchy (`manager_id` → `employee_id`) in `employees` for self-join queries.
- Unsold products so anti-join patterns return real rows.

## How to Run Locally

Requires Python 3.10+ (tested with Python 3.15 and SQLite 3.53 — native `RIGHT JOIN` and `FULL OUTER JOIN` supported since SQLite 3.39.0).

```bash
python setup_db.py
python verify_queries.py
```

`verify_queries.py` executes every query in `week-1/day-1/queries_day1.sql` and `week-1/day-2/queries_day2.sql`, prints row counts and sample output, and regenerates `week-1/day-1/sales_export_day1.csv`.

## Git Branch Workflow

- `main`: Repository setup (`README.md`, `setup_db.py`, `verify_queries.py`, `.gitignore`)
- `feature/week-1-day-1`: `feat: sql-fundamentals week-1-day-1 complete`
- `feature/week-1-day-2`: `feat: sql-joins week-1-day-2 complete`
