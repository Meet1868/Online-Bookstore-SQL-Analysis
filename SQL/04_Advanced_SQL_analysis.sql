-- Advanced SQL analysis

-- 1. Total books sold for each genre

SELECT
    b.Genre,
    SUM(o.Quantity) AS Total_Books_Sold
FROM Books b
JOIN Orders o
ON b.Book_ID = o.Book_ID
GROUP BY b.Genre
ORDER BY Total_Books_Sold DESC;


-- 2. Average price of Fantasy books

SELECT
    Round(AVG(Price),2) AS Average_Price
FROM Books
WHERE Genre = 'Fantasy';


-- 3. Customers who placed at least 2 orders

SELECT
    c.Customer_ID,
    c.Name,
    COUNT(o.Order_ID) AS Order_Count
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
HAVING COUNT(o.Order_ID) >= 2;


-- 4. Most frequently ordered book

SELECT
    b.Book_ID,
    b.Title,
    SUM(o.Quantity) AS Total_Quantity_Ordered
FROM Books b
JOIN Orders o
ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title
ORDER BY Total_Quantity_Ordered DESC
LIMIT 1;


-- 5. Top 3 most expensive Fantasy books

SELECT *
FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC
LIMIT 3;


-- 6. Total quantity of books sold by each author

SELECT
    b.Author,
    SUM(o.Quantity) AS Total_Books_Sold
FROM Books b
JOIN Orders o
ON b.Book_ID = o.Book_ID
GROUP BY b.Author
ORDER BY Total_Books_Sold DESC;


-- 7. Cities where customers spent over $30 in total

SELECT
    c.City,
    c.Name,
    SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name, c.City
HAVING SUM(o.Total_Amount) > 30;


-- 8. Customer who spent the most

SELECT
    c.Customer_ID,
    c.Name,
    SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY Total_Spent DESC
LIMIT 1;


-- 9. Calculate remaining stock

SELECT
    b.Book_ID,
    b.Title,
    b.Stock AS Opening_Stock,
    COALESCE(SUM(o.Quantity), 0) AS Ordered_Quantity,
    b.Stock - COALESCE(SUM(o.Quantity), 0)
        AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o
ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title, b.Stock
ORDER BY b.Book_ID;



-- 10. Find the top 5 customers by total spending

SELECT
    c.Customer_ID,
    c.Name,
    SUM(o.Total_Amount) AS Total_Spent
FROM Customers c
JOIN Orders o
ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.Name
ORDER BY Total_Spent DESC
LIMIT 5;


-- 11. Calculate monthly revenue

SELECT
    DATE_TRUNC('month', Order_Date)::DATE AS Month,
    SUM(Total_Amount) AS Monthly_Revenue
FROM Orders
GROUP BY DATE_TRUNC('month', Order_Date)
ORDER BY Month;


-- 12. Find customers who never placed an order

SELECT
    c.Customer_ID,
    c.Name,
    c.Email
FROM Customers c
LEFT JOIN Orders o
ON c.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;


-- 13. Calculate each book's percentage
-- contribution to total revenue

SELECT
    b.Book_ID,
    b.Title,
    SUM(o.Total_Amount) AS Book_Revenue,
    ROUND(
        SUM(o.Total_Amount) * 100.0 /
        NULLIF((SELECT SUM(Total_Amount) FROM Orders), 0),
        2
    ) AS Revenue_Percentage
FROM Books b
JOIN Orders o
ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID, b.Title
ORDER BY Book_Revenue DESC;


-- 14. Rank books by revenue within each genre

WITH Book_Revenue AS (
    SELECT
        b.Book_ID,
        b.Title,
        b.Genre,
        SUM(o.Total_Amount) AS Revenue
    FROM Books b
    JOIN Orders o
    ON b.Book_ID = o.Book_ID
    GROUP BY b.Book_ID, b.Title, b.Genre
)

SELECT
    Book_ID,
    Title,
    Genre,
    Revenue,
    DENSE_RANK() OVER (
        PARTITION BY Genre
        ORDER BY Revenue DESC
    ) AS Genre_Rank
FROM Book_Revenue
ORDER BY Genre, Genre_Rank;
