
-- =====================================================
-- PROJECT: Retail KPI Query Collection
-- FILE: queries.sql
-- PURPOSE: Five analytical reports and validation checks
-- =====================================================


-- REPORT 1: FILTERED SALES DETAILS
-- Show Hyderabad sales during November 2026.
-- Revenue = quantity * unit_price.

SELECT
    sale_id AS "Sale ID",
    sale_date AS "Sale Date",
    product_id AS "Product ID",
    quantity AS "Units Sold",
    unit_price AS "Unit Price (INR)",
    quantity * unit_price AS "Sale Value (INR)",
    region AS "Region"
FROM sales
WHERE region = 'Hyderabad'
  AND sale_date >= '2026-11-01'
  AND sale_date <= '2026-11-30'
ORDER BY
    (quantity * unit_price) DESC,
    sale_id ASC;


-- REPORT 2: TOP SALES TRANSACTIONS
-- Sort transactions by value, highest first.
-- sale_id provides deterministic tie-breaking.

SELECT
    sale_id AS "Sale ID",
    sale_date AS "Sale Date",
    product_id AS "Product ID",
    quantity AS "Units Sold",
    unit_price AS "Unit Price (INR)",
    quantity * unit_price AS "Sale Value (INR)",
    COALESCE(region, 'Unknown Region') AS "Region"
FROM sales
ORDER BY
    (quantity * unit_price) DESC,
    sale_id ASC
LIMIT 10;


-- REPORT 3: REGIONAL KPI SUMMARY
-- NULL regions are explicitly represented as Unknown Region.
-- Average Sale Value = Revenue / Number of Sales.

SELECT
    COALESCE(region, 'Unknown Region') AS "Region",
    SUM(quantity * unit_price) AS "Revenue (INR)",
    SUM(quantity) AS "Total Units",
    COUNT(*) AS "Number of Sales",
    ROUND(
        SUM(quantity * unit_price) * 1.0 / COUNT(*), 2
    ) AS "Average Sale Value (INR)"
FROM sales
GROUP BY region
ORDER BY SUM(quantity * unit_price) DESC;


-- REPORT 4: CATEGORY REVENUE
-- LEFT JOIN retains categories even when they have
-- no products or sales.

SELECT
    c.category_name AS "Category",
    COUNT(DISTINCT p.product_id) AS "Number of Products",
    COUNT(s.sale_id) AS "Number of Sales",
    COALESCE(SUM(s.quantity), 0) AS "Units Sold",
    COALESCE(SUM(s.quantity * s.unit_price), 0)
        AS "Revenue (INR)"
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
LEFT JOIN sales s
    ON p.product_id = s.product_id
GROUP BY c.category_id, c.category_name
ORDER BY SUM(s.quantity * s.unit_price) DESC;


-- REPORT 5: PRODUCT PERFORMANCE
-- Retain all products, including products with zero sales.

SELECT
    p.product_id AS "Product ID",
    p.product_name AS "Product",
    c.category_name AS "Category",
    COUNT(s.sale_id) AS "Number of Sales",
    COALESCE(SUM(s.quantity), 0) AS "Units Sold",
    COALESCE(SUM(s.quantity * s.unit_price), 0)
        AS "Revenue (INR)",
    CASE
        WHEN COUNT(s.sale_id) = 0 THEN 'No Sales'
        ELSE 'Sold'
    END AS "Sales Status"
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
LEFT JOIN sales s
    ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY SUM(s.quantity * s.unit_price) DESC;


-- =====================================================
-- VALIDATION CHECK 1: REVENUE RECONCILIATION
-- Regional revenue must equal overall revenue.
-- =====================================================

SELECT
    (SELECT SUM(quantity * unit_price) FROM sales)
        AS "Overall Revenue (INR)",

    (SELECT SUM(region_revenue)
     FROM (
         SELECT
             COALESCE(region, 'Unknown Region') AS region_name,
             SUM(quantity * unit_price) AS region_revenue
         FROM sales
         GROUP BY region
     ))
        AS "Regional Revenue Total (INR)",

    CASE
        WHEN
            (SELECT SUM(quantity * unit_price) FROM sales)
            =
            (SELECT SUM(region_revenue)
             FROM (
                 SELECT
                     region,
                     SUM(quantity * unit_price) AS region_revenue
                 FROM sales
                 GROUP BY region
             ))
        THEN 'PASS'
        ELSE 'FAIL'
    END AS "Reconciliation Status";


-- =====================================================
-- VALIDATION CHECK 2: HAVING EXAMPLE
-- Display regions with revenue greater than Rs. 5000.
-- =====================================================

SELECT
    COALESCE(region, 'Unknown Region') AS "Region",
    SUM(quantity * unit_price) AS "Revenue (INR)"
FROM sales
GROUP BY region
HAVING SUM(quantity * unit_price) > 5000
ORDER BY SUM(quantity * unit_price) DESC;


-- =====================================================
-- VALIDATION CHECK 3: THREE SELECTED SALES
-- Manual transaction-level revenue verification.
-- =====================================================

SELECT
    sale_id AS "Sale ID",
    quantity AS "Quantity",
    unit_price AS "Unit Price (INR)",
    quantity * unit_price AS "Calculated Revenue (INR)"
FROM sales
WHERE sale_id IN (1, 5, 10)
ORDER BY sale_id;
