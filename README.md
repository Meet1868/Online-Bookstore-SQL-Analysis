# Online Bookstore SQL Analysis

## Project Overview

This project focuses on analysing an Online Bookstore database using PostgreSQL. The objective is to explore bookstore sales, customer purchasing behaviour, book performance, and revenue trends using SQL queries.

The project demonstrates practical SQL skills, data validation, data aggregation, and business analysis.

## Tools & Technologies

- **Database:** PostgreSQL
- **SQL Environment:** pgAdmin 4
- **Language:** SQL

## Database Structure

The database consists of three main tables:

| Table | Description |
|---|---|
| Books | Contains book details such as title, author, genre, price, and stock. |
| Customers | Contains customer information, including name, email, city, and country. |
| Orders | Contains order details, customer IDs, book IDs, quantities, dates, and total amounts. |

## Project Workflow

1. Created the OnlineBookstore database and its tables.
2. Imported the CSV datasets into PostgreSQL.
3. Performed data validation to identify potential data-quality issues.
4. Wrote basic SQL queries to explore the database.
5. Performed advanced analysis using joins, aggregations, CTEs, and window functions.
6. Exported selected query results for further review.

## SQL Concepts Used

- SELECT, WHERE, ORDER BY, LIMIT
- GROUP BY and HAVING
- Aggregate functions: SUM(), COUNT(), AVG(), MIN(), MAX()
- JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK()
- Date and Time Functions
- Data Validation

## Business Questions Answered

- Retrieve all books belonging to the Fiction genre.
- Find books published after 1950.
- Retrieve customers from Canada.
- Find all orders placed in November 2023.
- Calculate the total stock available across all books.
- Find the most expensive book in the bookstore.
- Identify customers who placed orders with a quantity greater than 1.
- Retrieve orders where the total amount is greater than $20.
- Display all distinct book genres.
- Find the book with the lowest stock.
- Calculate the total revenue generated from all orders.
- Calculate the total number of books sold for each genre.
- Calculate the average price of books belonging to the Fantasy genre.
- Find customers who have placed at least two orders.
- Identify the most frequently ordered book based on total quantity sold.
- Retrieve the top 3 most expensive books in the Fantasy genre.
- Calculate the total quantity of books sold by each author.
- Identify customers and their cities where total spending exceeds $30.
- Find the customer who has spent the highest amount.
- Calculate the remaining stock of each book after accounting for orders.
- Identify the top 5 customers based on total spending.
- Analyse monthly revenue and identify the highest-revenue month.
- Find customers who have never placed an order.
- Calculate each book's percentage contribution to total bookstore revenue.
- Rank books within each genre based on revenue using the DENSE_RANK() window function.

## Project Files

- [Database and tables Creation](SQL/01_database_and_table_creation.sql)
- [Data Validation](SQL/02_Data_validation.sql)
- [Basic SQL Analysis](SQL/03_Basic_SQL_analysis.sql)
- [Advanced SQL Analysis](SQL/04_Advanced_SQL_analysis.sql)
- [Data Import Instructions](SQL/data_import_instructions.md)

## Selected Query Results

The [results](results/) folder contains selected exported analysis results:

- Monthly Revenue
- Book Ranking by Genre

## Screenshots

The [screenshots](screenshots/) folder contains selected screenshots of database tables, data validation, and SQL analysis results.

## Dataset

The project uses three CSV datasets:

- Books.csv
- Customers.csv
- Orders.csv

See the [dataset folder](dataset/) for the files.

## Conclusion

This project provided practical experience in using PostgreSQL to query relational databases, validate data, analyse sales performance, and extract business insights.

It demonstrates my ability to use SQL for data exploration and business-oriented analysis.
