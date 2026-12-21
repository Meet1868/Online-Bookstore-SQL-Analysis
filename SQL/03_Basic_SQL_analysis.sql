-- Basic SQL analysis

-- 1. Retrieve all books in the "Fiction" genre:
select * from Books 
where Genre = 'Fiction';

-- 2. Find books published after the year 1950:
select * from books
where Published_Year > 1950;

--3. List all customers from the Canada:
select * from customers
where country = 'Canada';

--4. Show orders placed in November 2023:
select * from orders 
where order_date between '01-11-2023' AND '30-11-2023';

--5. Retrieve the total stock of books available:
SELECT SUM(stock) AS Total_Stock
From Books;

--6. Find the details of the most expensive book:
select * from books
order by price desc
limit 1;

--7. Show all customers who ordered more than 1 quantity of a book:
select * from orders
where quantity>1;

--8. Retrieve all orders where the total amount exceeds $20:
select * from orders
where total_amount > 20;

--9. List all genres available in the Books table:
select distinct Genre from books;

--10. Find the book with the lowest stock:
select * from books
order by stock asc
limit 1;

--11. Calculate the total revenue generated from all orders:
select sum(total_amount) as Revenue from orders;