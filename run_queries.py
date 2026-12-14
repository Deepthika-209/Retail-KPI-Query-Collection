
import sqlite3
from pathlib import Path

# Project directory
BASE_DIR = Path(__file__).resolve().parent

DB_PATH = BASE_DIR / "retail.db"
SQL_PATH = BASE_DIR / "queries.sql"
OUTPUT_DIR = BASE_DIR / "outputs"

OUTPUT_DIR.mkdir(exist_ok=True)

# Five reports and three validation queries
REPORT_NAMES = [
    "REPORT 1: FILTERED SALES DETAILS",
    "REPORT 2: TOP SALES TRANSACTIONS",
    "REPORT 3: REGIONAL KPI SUMMARY",
    "REPORT 4: CATEGORY REVENUE",
    "REPORT 5: PRODUCT PERFORMANCE",
    "VALIDATION 1: REVENUE RECONCILIATION",
    "VALIDATION 2: HAVING EXAMPLE",
    "VALIDATION 3: SELECTED SALES VERIFICATION"
]


def format_result(cursor):
    """Format SQL query results into readable text."""

    columns = [description[0] for description in cursor.description]
    rows = cursor.fetchall()

    if not rows:
        return "No records found.\n"

    widths = [
        max(len(str(column)), max(len(str(row[i])) for row in rows))
        for i, column in enumerate(columns)
    ]

    header = " | ".join(
        str(column).ljust(widths[i])
        for i, column in enumerate(columns)
    )

    separator = "-+-".join("-" * width for width in widths)

    output = [header, separator]

    for row in rows:
        output.append(
            " | ".join(
                str(value).ljust(widths[i])
                for i, value in enumerate(row)
            )
        )

    output.append(f"\nTotal records: {len(rows)}")

    return "\n".join(output) + "\n"


def main():

    if not DB_PATH.exists():
        print("Database not found. Run the database setup first.")
        return

    if not SQL_PATH.exists():
        print("queries.sql not found.")
        return

    sql_text = SQL_PATH.read_text(encoding="utf-8")

    # Split SQL file into individual statements.
    statements = [
        statement.strip()
        for statement in sql_text.split(";")
        if statement.strip()
    ]

    if len(statements) != len(REPORT_NAMES):
        print("Error: Expected 8 SQL statements.")
        print("Found:", len(statements))
        return

    output_file = OUTPUT_DIR / "execution_results.txt"

    results = []

    with sqlite3.connect(DB_PATH) as connection:

        connection.execute("PRAGMA foreign_keys = ON")

        for index, statement in enumerate(statements):

            cursor = connection.execute(statement)

            title = REPORT_NAMES[index]
            result = format_result(cursor)

            section = (
                "\n" + "=" * 75 + "\n"
                + title + "\n"
                + "=" * 75 + "\n"
                + result
            )

            print(section)
            results.append(section)

            # Check reconciliation result.
            if index == 5:
                reconciliation = cursor.fetchone() if False else None

                # Result was already fetched by format_result.
                # Re-execute the query to check its status.
                check_cursor = connection.execute(statement)
                check = check_cursor.fetchone()

                if check[2] != "PASS":
                    raise RuntimeError("Revenue reconciliation failed!")

                print("RECONCILIATION CHECK PASSED!")

    # Save all outputs.
    output_file.write_text(
        "".join(results),
        encoding="utf-8"
    )

    print("\nAll reports executed successfully.")
    print("Results saved to:", output_file)


if __name__ == "__main__":
    main()
