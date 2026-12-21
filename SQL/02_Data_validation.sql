-- Data validation: 


-- 1. Check duplicate customer emails

SELECT
    Email,
    COUNT(*) AS Duplicate_Count
FROM Customers
WHERE Email IS NOT NULL
GROUP BY Email
HAVING COUNT(*) > 1;


-- 2. Check missing book information

SELECT *
FROM Books
WHERE Title IS NULL
   OR Author IS NULL
   OR Price IS NULL;


-- 3. Check invalid order references

SELECT o.*
FROM Orders o
LEFT JOIN Books b
ON o.Book_ID = b.Book_ID
WHERE b.Book_ID IS NULL;


-- 4. Check whether order amount matches
-- book price multiplied by quantity

SELECT
    o.Order_ID,
    b.Title,
    o.Quantity,
    b.Price,
    o.Total_Amount,
    b.Price * o.Quantity AS Expected_Amount
FROM Orders o
JOIN Books b
ON o.Book_ID = b.Book_ID
WHERE o.Total_Amount <> b.Price * o.Quantity;


-- 5. Check negative or zero quantities

SELECT *
FROM Orders
WHERE Quantity <= 0;
