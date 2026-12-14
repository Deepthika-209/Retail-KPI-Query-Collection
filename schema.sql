
-- =====================================================
-- PROJECT: Retail KPI Query Collection
-- DATABASE: SQLite
-- PURPOSE: Retail sales analysis using synthetic data
-- =====================================================

PRAGMA foreign_keys = ON;

-- 1. CATEGORY TABLE
-- Grain: One row per product category.

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE
);

-- 2. PRODUCTS TABLE
-- Grain: One row per product.

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category_id INTEGER NOT NULL,
    list_price INTEGER NOT NULL CHECK (
        typeof(list_price) = 'integer' AND list_price >= 0
    ),
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
);

-- 3. SALES TABLE
-- Grain: One row per sales transaction.
-- region is nullable to represent missing region information.

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (
        typeof(quantity) = 'integer' AND quantity > 0
    ),
    unit_price INTEGER NOT NULL CHECK (
        typeof(unit_price) = 'integer' AND unit_price >= 0
    ),
    region TEXT,
    sale_date TEXT NOT NULL CHECK (
        length(sale_date) = 10
        AND sale_date GLOB
        '[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]'
        AND date(sale_date) IS NOT NULL
        AND date(sale_date) = sale_date
    ),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- =====================================================
-- INSERT CATEGORY DATA
-- =====================================================

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Home & Kitchen'),
(4, 'Books & Stationery');

-- =====================================================
-- INSERT PRODUCT DATA
-- =====================================================

INSERT INTO products VALUES
(101, 'Wireless Mouse', 1, 799),
(102, 'Bluetooth Headphones', 1, 1999),
(103, 'USB Keyboard', 1, 999),
(104, 'Cotton T-Shirt', 2, 499),
(105, 'Denim Jeans', 2, 1299),
(106, 'Water Bottle', 3, 299),
(107, 'Electric Kettle', 3, 1499),
(108, 'Table Lamp', 3, 899);

-- Product 108 is intentionally left unsold.

-- =====================================================
-- INSERT 18 SYNTHETIC SALES TRANSACTIONS
-- =====================================================

INSERT INTO sales VALUES
(1, 101, 2, 799, 'Hyderabad', '2026-11-01'),
(2, 102, 1, 1899, 'Bengaluru', '2026-11-02'),
(3, 104, 3, 499, 'Hyderabad', '2026-11-03'),
(4, 105, 1, 1299, 'Chennai', '2026-11-04'),
(5, 106, 4, 299, 'Bengaluru', '2026-11-05'),
(6, 103, 2, 999, 'Hyderabad', '2026-11-06'),
(7, 107, 1, 1399, 'Chennai', '2026-11-07'),
(8, 101, 3, 799, 'Bengaluru', '2026-11-08'),
(9, 104, 2, 499, 'Chennai', '2026-11-09'),
(10, 102, 2, 1899, 'Hyderabad', '2026-11-10'),
(11, 106, 3, 299, NULL, '2026-11-11'),
(12, 105, 2, 1299, 'Bengaluru', '2026-11-12'),
(13, 103, 1, 999, 'Chennai', '2026-11-13'),
(14, 107, 2, 1399, 'Hyderabad', '2026-11-14'),
(15, 101, 1, 799, 'Chennai', '2026-11-15'),
(16, 104, 4, 499, NULL, '2026-11-16'),
(17, 106, 2, 299, 'Hyderabad', '2026-11-17'),
(18, 102, 1, 1899, 'Bengaluru', '2026-11-18');
