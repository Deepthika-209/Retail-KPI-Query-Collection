
# Retail KPI Query Collection
## Week 02 – Practical Assignment

### 1. Project Overview

This project demonstrates retail sales analysis using SQLite and Python. A small relational database was created with fictional retail data to generate business reports and validate key performance indicators (KPIs).

The project focuses on regional revenue, product performance, category-wise sales, transaction analysis and revenue reconciliation.

### 2. Dataset Description

The database contains three relational tables:

| Table | Description | Records |
|---|---|---:|
| categories | Product category details | 4 |
| products | Product information | 8 |
| sales | Individual sales transactions | 18 |

The dataset contains four categories, eight products and eighteen synthetic sales transactions.

All prices are stored as integer rupee values. Sale dates use ISO format (YYYY-MM-DD).

Two sales records have missing region values, represented using NULL. The Table Lamp product has no sales.

### 3. Report 1 – Filtered Sales Details

This report retrieves sales from Hyderabad during November 2026 and sorts transactions by sale value in descending order.

**Observations:**
- Six sales transactions were recorded in Hyderabad.
- The highest transaction value was ₹3,798.
- The lowest transaction value was ₹598.

### 4. Report 2 – Top Sales Transactions

This report identifies the ten highest-value sales transactions.

**Observations:**
- Sale ID 10 recorded the highest transaction value of ₹3,798.
- Sale ID 14 recorded the second-highest value of ₹2,798.
- Sale ID 12 recorded ₹2,598.

Transaction IDs are used as secondary sorting keys to ensure deterministic ordering.

### 5. Report 3 – Regional KPI Summary

This report calculates revenue, total units sold, transaction count and average sale value for each region.

| Region | Revenue (₹) | Units | Sales | Average Sale Value (₹) |
|---|---:|---:|---:|---:|
| Hyderabad | 12,287 | 13 | 6 | 2,047.83 |
| Bengaluru | 9,989 | 11 | 5 | 1,997.80 |
| Chennai | 5,494 | 6 | 5 | 1,098.80 |
| Unknown Region | 2,893 | 7 | 2 | 1,446.50 |
| **Total** | **30,663** | **37** | **18** | **1,703.50** |

Average Sale Value is calculated as:

Average Sale Value = Total Revenue / Number of Sales Transactions.

The denominator is the number of transactions, not the number of units sold.

Missing regions are represented as "Unknown Region" using COALESCE().

### 6. Report 4 – Category Revenue

This report calculates category-wise revenue, product count, transaction count and units sold.

| Category | Products | Sales | Units | Revenue (₹) |
|---|---:|---:|---:|---:|
| Electronics | 3 | 8 | 13 | 15,387 |
| Clothing | 2 | 5 | 12 | 8,388 |
| Home & Kitchen | 3 | 5 | 12 | 6,888 |
| Books & Stationery | 0 | 0 | 0 | 0 |

The LEFT JOIN ensures that categories without products or sales are retained.

Books & Stationery has no products and therefore generates zero revenue.

### 7. Report 5 – Product Performance

This report analyses individual product performance, including products with no matching sales.

| Product | Sales | Units | Revenue (₹) | Status |
|---|---:|---:|---:|---|
| Bluetooth Headphones | 3 | 4 | 7,596 | Sold |
| Wireless Mouse | 3 | 6 | 4,794 | Sold |
| Cotton T-Shirt | 3 | 9 | 4,491 | Sold |
| Electric Kettle | 2 | 3 | 4,197 | Sold |
| Denim Jeans | 2 | 3 | 3,897 | Sold |
| USB Keyboard | 2 | 3 | 2,997 | Sold |
| Water Bottle | 3 | 9 | 2,691 | Sold |
| Table Lamp | 0 | 0 | 0 | No Sales |

The Table Lamp is retained using LEFT JOIN and correctly identified as a zero-sales product.

### 8. Revenue Reconciliation

The regional revenue totals were compared with the overall sales revenue.

| Metric | Amount (₹) |
|---|---:|
| Overall Revenue | 30,663 |
| Regional Revenue Total | 30,663 |
| Difference | 0 |

**Reconciliation Status: PASS**

This confirms that all transactions, including those with missing region values, are included in the regional revenue calculation.

### 9. Manual Transaction Verification

Three selected sales were independently checked.

| Sale ID | Quantity | Unit Price (₹) | Calculated Revenue (₹) |
|---|---:|---:|---:|
| 1 | 2 | 799 | 1,598 |
| 5 | 4 | 299 | 1,196 |
| 10 | 2 | 1,899 | 3,798 |

The calculated transaction values match the SQL query outputs.

### 10. HAVING Clause Example

The HAVING clause was used to identify regions with revenue greater than ₹5,000.

The resulting regions were:

- Hyderabad: ₹12,287
- Bengaluru: ₹9,989
- Chennai: ₹5,494

HAVING filters aggregated groups after GROUP BY, whereas WHERE filters individual records before aggregation.

Unknown Region was excluded because its revenue was below the specified threshold.

### 11. Key Business Findings

1. Hyderabad generated the highest regional revenue of ₹12,287, contributing approximately 40.1% of total revenue.

2. Bluetooth Headphones was the highest-revenue product, generating ₹7,596 from four units sold across three transactions.

3. The Table Lamp recorded zero sales, indicating that its sales performance may need further investigation.

4. Missing region information accounted for ₹2,893 in revenue across two transactions, highlighting an opportunity to improve sales data completeness.

### 12. Testing and Validation

The following checks were completed successfully:

- Database creation and record-count verification.
- Primary key and foreign key validation.
- Invalid foreign key insertion rejected successfully.
- Transaction rollback verified.
- All five analytical reports executed successfully.
- Revenue reconciliation returned PASS.
- Three selected transactions manually verified.

### 13. Limitations

- The dataset is synthetic and does not represent actual business transactions.
- The analysis covers only November 2026.
- No taxes, discounts, returns or operating costs are considered.
- Revenue represents gross sales value calculated using quantity multiplied by unit selling price.
- The project uses SQLite-specific SQL syntax and date functions.

### 14. Conclusion

The Retail KPI Query Collection successfully demonstrates relational database design, SQL joins, filtering, aggregation and business KPI analysis using SQLite and Python.

The reports provide insights into regional sales, category revenue and product performance. The successful reconciliation and integrity checks demonstrate the reliability of the generated analytical results.
