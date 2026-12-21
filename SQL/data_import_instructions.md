# Data Import Instructions

This guide explains how to import the bookstore CSV datasets into PostgreSQL using pgAdmin 4.

## Prerequisites

- PostgreSQL installed.
- pgAdmin 4 installed.
- Download the following CSV files from the `dataset` folder:
  - `Books.csv`
  - `Customers.csv`
  - `Orders.csv`

## Import CSV Files Using pgAdmin 4

### 1. Open pgAdmin 4

Connect to your PostgreSQL server and open the `OnlineBookstore` database.

### 2. Import Books.csv

1. Navigate to **Schemas → public → Tables**.
2. Right-click the `books` table.
3. Select **Import/Export Data**.
4. Select **Import**.
5. Browse and select `Books.csv`.
6. Set Format to `CSV`.
7. Enable **Header**.
8. Set Delimiter to comma (`,`).
9. Click **OK**.

### 3. Import Customers.csv

Repeat the same steps for the `customers` table and select `Customers.csv`.

### 4. Import Orders.csv

Repeat the same steps for the `orders` table and select `Orders.csv`.

**Important:** Import the files in this order:

1. Books.csv
2. Customers.csv
3. Orders.csv

This order maintains the foreign key relationships.

## Verify Imported Data

Run these queries in the Query Tool:

```sql
SELECT COUNT(*) FROM Books;

SELECT COUNT(*) FROM Customers;

SELECT COUNT(*) FROM Orders;
```

These queries display the number of records imported into each table.

## Notes

- Make sure the CSV column names and order match the database table definitions.
- Ensure the Header option is enabled during import.
- Import all three datasets into the correct tables.
