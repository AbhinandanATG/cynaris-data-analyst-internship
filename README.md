# Cynaris Solutions — Data Analyst Internship

**Candidate:** Abinandan SP (`CND-02182`)  
**Internship ID:** `INT-03025`  
**Track:** Data Analyst Intern (3-Month Programme)  
**Scope in this repo:** Week 1 — Days 1 to 5 Deliverables

## Repository Structure

```text
cynaris-data-analyst-internship/
├── .gitignore
├── README.md
├── setup_db.py                      # Builds the sample SQLite sales database (sample_sales.db)
├── verify_queries.py                # Runs & verifies Days 1–4 SQL scripts, exports Day 1 CSV
└── week-1/
    ├── day-1/
    │   ├── queries_day1.sql         # 10 SELECT/WHERE queries (AND, OR, NOT, LIKE, IN, BETWEEN, IS NULL)
    │   ├── sales_export_day1.csv    # Exported result set from Query 10
    │   └── day1_notes.md            # CIA insights, career research, viva Q&A
    ├── day-2/
    │   ├── queries_day2.sql         # INNER, LEFT, RIGHT, FULL OUTER JOIN, duplicate fix, self-join
    │   └── day2_notes.md            # CIA insights, career research, viva Q&A
    ├── day-3/
    │   ├── queries_day3.sql         # 8 aggregate queries (COUNT/SUM/AVG/MAX/MIN, GROUP BY, HAVING) + SUM() OVER()
    │   └── day3_notes.md            # Viva Q&A & PR summary
    ├── day-4/
    │   ├── queries_day4.sql         # Non-correlated & correlated subqueries, CTEs, 2 chained CTEs, EXISTS vs IN
    │   └── day4_notes.md            # Viva Q&A & PR summary
    └── day-5/
        ├── analysis_day5.ipynb      # Pandas EDA notebook (load, inspect, filter, clean, groupby, export)
        ├── sales_raw_day5.csv       # Raw line-item sales extract with intentional missing values
        ├── sales_cleaned_day5.csv   # Cleaned dataset output matching notebook transforms
        └── day5_notes.md            # Viva Q&A & PR summary
```

## Sample Sales Database Schema

- **`regions`**: `region_id`, `region_name`, `country`
- **`customers`**: `customer_id`, `full_name`, `email` (nullable), `city`, `region_id`, `segment`, `signup_date`, `referral_code` (nullable)
- **`employees`**: `employee_id`, `full_name`, `role`, `manager_id` (self-referencing FK), `region_id`, `hire_date`
- **`products`**: `product_id`, `product_name`, `category`, `unit_price`, `supplier_name`, `is_active`
- **`orders`**: `order_id`, `customer_id` (nullable for walk-in guest orders), `employee_id`, `order_date`, `status`, `shipping_city`, `discount_pct` (nullable), `notes` (nullable)
- **`order_items`**: `order_item_id`, `order_id`, `product_id`, `quantity`, `unit_price_at_sale`

## How to Run Locally

```bash
python setup_db.py
python verify_queries.py
```

For Day 5's Jupyter notebook:

```bash
pip install pandas jupyter
jupyter notebook week-1/day-5/analysis_day5.ipynb
```

## Git Branch Workflow

- `main`: Base setup (`README.md`, `.gitignore`, `setup_db.py`, `verify_queries.py`)
- `feature/week-1-day-1`: `feat: sql-fundamentals week-1-day-1 complete`
- `feature/week-1-day-2`: `feat: sql-joins week-1-day-2 complete`
- `feature/week-1-day-3`: `feat: sql-aggregations week-1-day-3 complete`
- `feature/week-1-day-4`: `feat: sql-cte week-1-day-4 complete`
- `feature/week-1-day-5`: `feat: python-pandas week-1-day-5 complete`
