# Retail KPI Query Collection

## 1. Project Overview

This project demonstrates how SQL can be used to analyze retail sales data and generate useful business reports.

A small relational database is created using SQLite, containing categories, products, and sales transactions. SQL queries are used to calculate revenue, units sold, average sale value, regional performance, category performance, and product performance.

Python is used to execute the SQL queries and save their results in a text file.

## 2. Dataset Description

The project uses synthetic retail data.

| Table | Description | Records |
|---|---|---:|
| categories | Product categories | 4 |
| products | Products belonging to categories | 8 |
| sales | Individual sales transactions | 18 |

### Data characteristics
- Prices are stored as integer rupee values.
- Sale dates use ISO format (`YYYY-MM-DD`).
- One product intentionally has no sales.
- Some sales have a missing region.
- Foreign key and CHECK constraints validate data integrity.

## 3. Project Structure

```text
Retail-KPI-Query-Collection/
│
├── schema.sql
├── queries.sql
├── run_queries.py
├── test_integrity.py
├── report.md
├── README.md
├── retail.db
│
└── outputs/
    └── execution_results.txt
```

**File descriptions:**

- `schema.sql` – Creates database tables, constraints, and sample data.
- `queries.sql` – Contains SQL queries for the five main analytical reports and validation checks.
- `run_queries.py` – Executes SQL queries and saves formatted results.
- `test_integrity.py` – Tests whether invalid foreign key references are rejected.
- `report.md` – Documents query results, KPI calculations, validation, and business findings.
- `retail.db` – SQLite database generated from the schema.
- `outputs/execution_results.txt` – Stores the executed query results.

## 4. Prerequisites

- Python 3.9 or later.
- SQLite support through Python's built-in `sqlite3` module.
- Visual Studio Code or any Python-compatible editor.

No external Python packages are required.

## 5. Execution Instructions

Run the following commands from the project directory.

### Step 1: Check Python and SQLite

```bash
python --version
python -c "import sqlite3; print(sqlite3.sqlite_version)"
```

### Step 2: Create the database

```bash
python -c "import sqlite3; c=sqlite3.connect('retail.db'); c.executescript(open('schema.sql', encoding='utf-8').read()); c.commit(); c.close(); print('Database created successfully!')"
```

Run this setup command only when creating a fresh database. If `retail.db` already exists and you want to rebuild it, delete the existing database file first.

### Step 3: Test data integrity

```bash
python test_integrity.py
```

Expected result:

```text
SUCCESS: Invalid foreign key rejected
Reason: FOREIGN KEY constraint failed
```

### Step 4: Execute analytical queries

```bash
python run_queries.py
```

The script executes the SQL reports and saves the formatted output to:

```text
outputs/execution_results.txt
```

## 6. Reports Generated

The project generates the following reports:

1. Filtered sales details for a selected region and date range.
2. Top 10 sales transactions by transaction value.
3. Regional KPIs, including revenue, units sold, transaction count, and average sale value.
4. Category-wise revenue and sales performance, including categories without products.
5. Product-wise performance, including products with zero sales.

Additional validation queries perform:
- Overall and regional revenue reconciliation.
- Group filtering using the `HAVING` clause.
- Manual verification of selected sales transactions.

## 7. Key Findings

- Total sales revenue is ₹30,663 across 18 transactions.
- Hyderabad generated the highest regional revenue of ₹12,287.
- Bluetooth Headphones generated the highest product revenue of ₹7,596.
- The Table Lamp product had no sales.
- Revenue reconciliation passed with a difference of ₹0.

The average sale value is calculated using total revenue divided by the number of sales transactions.

## 8. Data Integrity and Validation

- Primary keys uniquely identify records.
- Foreign keys maintain relationships between tables.
- CHECK constraints prevent negative prices and invalid quantities.
- Foreign key enforcement is enabled for each database connection.
- An invalid product reference was tested and successfully rejected.
- Regional revenue was reconciled against total revenue.

## 9. Known Limitations

- The dataset contains synthetic sales records and does not represent actual retail transactions.
- The analysis covers a limited date range.
- Discounts, taxes, returns, and operating costs are not included.
- Revenue is calculated as quantity multiplied by unit selling price.
- Missing region values are grouped under `Unknown Region`.

## 10. Conclusion

This project demonstrates the use of SQLite and Python for retail data analysis. It applies relational database design, data integrity constraints, SQL filtering, joins, aggregation, grouping, and reconciliation to produce meaningful business reports.