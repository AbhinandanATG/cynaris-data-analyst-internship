"""Create and populate the sample SQLite sales database for Week 1 SQL tasks."""

from pathlib import Path
import sqlite3

DB_PATH = Path(__file__).resolve().parent / "sample_sales.db"


SCHEMA_SQL = """
PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS regions;
PRAGMA foreign_keys = ON;

CREATE TABLE regions (
    region_id   INTEGER PRIMARY KEY,
    region_name TEXT NOT NULL,
    country     TEXT NOT NULL
);

CREATE TABLE customers (
    customer_id   INTEGER PRIMARY KEY,
    full_name     TEXT NOT NULL,
    email         TEXT,
    city          TEXT NOT NULL,
    region_id     INTEGER REFERENCES regions(region_id),
    segment       TEXT NOT NULL CHECK (segment IN ('Enterprise', 'SMB', 'Consumer')),
    signup_date   TEXT NOT NULL,
    referral_code TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name   TEXT NOT NULL,
    role        TEXT NOT NULL,
    manager_id  INTEGER REFERENCES employees(employee_id),
    region_id   INTEGER REFERENCES regions(region_id),
    hire_date   TEXT NOT NULL
);

CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  TEXT NOT NULL,
    category      TEXT NOT NULL,
    unit_price    REAL NOT NULL,
    supplier_name TEXT NOT NULL,
    is_active     INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER REFERENCES customers(customer_id),
    employee_id   INTEGER REFERENCES employees(employee_id),
    order_date    TEXT NOT NULL,
    status        TEXT NOT NULL CHECK (status IN ('Completed', 'Shipped', 'Pending', 'Cancelled')),
    shipping_city TEXT NOT NULL,
    discount_pct  REAL,
    notes         TEXT
);

CREATE TABLE order_items (
    order_item_id      INTEGER PRIMARY KEY,
    order_id           INTEGER NOT NULL REFERENCES orders(order_id),
    product_id         INTEGER NOT NULL REFERENCES products(product_id),
    quantity           INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_sale REAL NOT NULL
);
"""


def seed_database(conn: sqlite3.Connection) -> None:
    regions = [
        (1, "South", "India"),
        (2, "West", "India"),
        (3, "North", "India"),
        (4, "East", "India"),
    ]

    customers = [
        (101, "Aarav Mehta", "aarav.mehta@example.com", "Bengaluru", 1, "Enterprise", "2026-01-12", "REF-BLR10"),
        (102, "Diya Nair", "diya.nair@example.com", "Kochi", 1, "SMB", "2026-02-05", None),
        (103, "Rohan Kulkarni", "rohan.k@example.com", "Mumbai", 2, "Enterprise", "2026-02-19", "REF-MUM20"),
        (104, "Sneha Sharma", None, "Pune", 2, "Consumer", "2026-03-04", None),
        (105, "Vikram Singh", "vikram.s@example.com", "Delhi", 3, "SMB", "2026-03-22", "REF-DEL05"),
        (106, "Ananya Iyer", "ananya.iyer@example.com", "Chennai", 1, "Enterprise", "2026-04-10", "REF-CHN15"),
        (107, "Kabir Bose", "kabir.bose@example.com", "Kolkata", 4, "Consumer", "2026-05-14", None),
        (108, "Meera Patel", "meera.patel@example.com", "Ahmedabad", 2, "SMB", "2026-06-01", "REF-AMD08"),
        (109, "Arjun Verma", None, "Jaipur", 3, "Consumer", "2026-07-19", None),
        (110, "Priya Menon", "priya.menon@example.com", "Hyderabad", 1, "Enterprise", "2026-08-25", "REF-HYD12"),
    ]
    # Note: customers 109 (Arjun Verma) and 110 (Priya Menon) have NO orders yet.

    employees = [
        (1, "Kavita Rao", "VP of Sales", None, 1, "2021-04-01"),
        (2, "Siddharth Joshi", "Regional Manager - South", 1, 1, "2022-06-15"),
        (3, "Neha Desai", "Regional Manager - West", 1, 2, "2022-09-10"),
        (4, "Aditya Kapoor", "Account Executive", 2, 1, "2023-03-20"),
        (5, "Pooja Reddy", "Account Executive", 2, 1, "2024-01-08"),
        (6, "Karan Malhotra", "Account Executive", 3, 2, "2024-05-12"),
        (7, "Ritu Sen", "Sales Representative", 3, 4, "2025-02-03"),
        (8, "Nikhil Gupta", "Sales Representative", 2, 3, "2025-11-17"),
    ]

    products = [
        (201, "Analytics Pro Suite", "Software", 12000.00, "DataSoft India", 1),
        (202, "BI Dashboard License", "Software", 6500.00, "DataSoft India", 1),
        (203, "Cloud Storage 1TB", "Cloud", 3200.00, "SkyVault Tech", 1),
        (204, "USB-C Docking Station", "Hardware", 4500.00, "NovaGear", 1),
        (205, "Ergonomic Wireless Mouse", "Hardware", 1800.00, "NovaGear", 1),
        (206, "SQL Mastery Workshop", "Training", 5000.00, "SkillBridge", 1),
        (207, "Data Governance Handbook", "Training", 1200.00, "SkillBridge", 0),
        (208, "Mechanical Keyboard", "Hardware", 5500.00, "NovaGear", 1),
        (209, "Legacy Reporting Tool", "Software", 2800.00, "OldStack Corp", 0),
        (210, "Enterprise Security Add-on", "Cloud", 9800.00, "SkyVault Tech", 1),
    ]
    # Note: products 207, 209, and 210 have NO order_items (unsold).

    orders = [
        (1001, 101, 4, "2026-09-02", "Completed", "Bengaluru", 10.0, "Annual renewal"),
        (1002, 102, 5, "2026-09-10", "Shipped", "Kochi", None, None),
        (1003, 103, 6, "2026-09-15", "Completed", "Mumbai", 5.0, "Priority onboarding"),
        (1004, 104, 6, "2026-09-20", "Cancelled", "Pune", 0.0, "Customer requested cancellation"),
        (1005, 105, 8, "2026-10-03", "Completed", "Delhi", None, "Standard invoice"),
        (1006, 106, 4, "2026-10-12", "Completed", "Chennai", 15.0, "Multi-seat discount"),
        (1007, 107, 7, "2026-10-25", "Pending", "Kolkata", None, None),
        (1008, 108, 6, "2026-11-04", "Shipped", "Ahmedabad", 7.5, "Follow up after delivery"),
        (1009, 101, 4, "2026-11-18", "Completed", "Bengaluru", 10.0, "Q4 hardware expansion"),
        (1010, 103, 6, "2026-11-29", "Pending", "Mumbai", None, "Awaiting PO approval"),
        (1011, 106, 5, "2026-12-05", "Completed", "Chennai", 12.0, "Training bundle"),
        # Walk-in / guest order with NULL customer_id (demonstrates RIGHT JOIN / FULL OUTER JOIN)
        (1012, None, 7, "2026-12-10", "Completed", "Kolkata", None, "Walk-in conference booth sale"),
    ]

    order_items = [
        (1, 1001, 201, 2, 12000.00),
        (2, 1001, 203, 3, 3200.00),
        (3, 1002, 204, 2, 4500.00),
        (4, 1002, 205, 4, 1800.00),
        (5, 1003, 201, 1, 12000.00),
        (6, 1003, 202, 2, 6500.00),
        (7, 1003, 206, 1, 5000.00),
        (8, 1004, 208, 2, 5500.00),
        (9, 1005, 202, 1, 6500.00),
        (10, 1005, 203, 2, 3200.00),
        (11, 1006, 201, 3, 12000.00),
        (12, 1006, 202, 2, 6500.00),
        (13, 1007, 205, 3, 1800.00),
        (14, 1008, 204, 1, 4500.00),
        (15, 1008, 208, 1, 5500.00),
        (16, 1009, 204, 4, 4500.00),
        (17, 1009, 208, 4, 5500.00),
        (18, 1010, 203, 5, 3200.00),
        (19, 1011, 206, 4, 5000.00),
        (20, 1012, 205, 2, 1800.00),
    ]

    conn.executemany("INSERT INTO regions VALUES (?, ?, ?)", regions)
    conn.executemany("INSERT INTO customers VALUES (?, ?, ?, ?, ?, ?, ?, ?)", customers)
    conn.executemany("INSERT INTO employees VALUES (?, ?, ?, ?, ?, ?)", employees)
    conn.executemany("INSERT INTO products VALUES (?, ?, ?, ?, ?, ?)", products)
    conn.executemany("INSERT INTO orders VALUES (?, ?, ?, ?, ?, ?, ?, ?)", orders)
    conn.executemany("INSERT INTO order_items VALUES (?, ?, ?, ?, ?)", order_items)
    conn.commit()


def build_database() -> Path:
    with sqlite3.connect(DB_PATH) as conn:
        conn.executescript(SCHEMA_SQL)
        seed_database(conn)
    return DB_PATH


if __name__ == "__main__":
    path = build_database()
    print(f"Created sample sales database: {path}")
    print(f"SQLite version: {sqlite3.sqlite_version}")
