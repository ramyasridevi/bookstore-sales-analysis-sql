-- Create Database
CREATE DATABASE OnlineBookstore;


-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);


DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);


SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;



-- Import Data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock) 
FROM 'C:\Users\RAMYA SRI DEVI\Desktop\SQL_Project\Practice Files SQL Projects\Books.csv' 
CSV HEADER;


-- Import Data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country) 
FROM 'C:\Users\RAMYA SRI DEVI\Desktop\SQL_Project\Practice Files SQL Projects\Books.csv' 
CSV HEADER;

-- Import Data into Orders Table
COPY Orders(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount) 
FROM 'C:\Users\RAMYA SRI DEVI\Desktop\SQL_Project\Practice Files SQL Projects\Books.csv' 
CSV HEADER;

--1) Retrieve all books in the "Fiction" genre:

select books, genre from Books 
where genre = 'Fiction';

-- 2) Find books published after the year 1950:

select books,Published_Year from Books
where Published_Year > 1950;

-- 3) List all customers from the Canada

select name, country from Customers
where country = 'Canada'

-- 4) Show orders placed in November 2023:

select * from Orders 
where Order_Date between '2023-11-01' and '2023-11-30'

-- 5) Retrieve the total stock of books available:

select sum(Stock) as "Total_Stock" from Books;

-- 6) Find the details of the most expensive book:

select max(Price) as "MaxCost" from Books; --single value
--or
SELECT Genre, MAX(Price) AS "Max_Cost"
FROM Books
GROUP BY Genre;   --multiple rows - grouped by genre
--or
select * from Books 
order by Price desc
limit 1; -- single row

-- 7) Show all customers who ordered more than 1 quantity of a book:

select name, email, country,quantity from Customers c join Orders o on c.Customer_Id = o.Customer_Id
where quantity >1
order by quantity;

-- 8) Retrieve all orders where the total amount exceeds $20:

select * from Orders 
where total_Amount >20;

-- 9) List all genres available in the Books table:

select distinct genre from Books;

-- 10) Find the book with the lowest stock:

select min(stock) from Books;
--or
select * from books 
order by stock 
limit 1

-- 11) Calculate the total revenue generated from all orders:
select sum(total_amount) as "Total_Revenue" from Orders


-- **********************************

-- 1) Retrieve the total number of books sold for each genre:

select genre , sum(quantity) as "total_books_sold" from Books b join Orders O
on b.book_Id = o.book_Id
group by genre 

-- 2) Find the average price of books in the "Fantasy" genre:

select avg(price) "avg_price" from Books
where genre = 'Fantacy'

--3) List customers who have placed at least 2 orders

SELECT Customer_ID, COUNT(Order_ID) AS Order_Count
FROM Orders
GROUP BY Customer_ID
HAVING COUNT(Order_ID) >= 2;

-- 4) Find the most frequently ordered book:

select book_id, count(order_id) as "Order_count"
from Orders 
group by book_id
order by count(order_id) desc
limit 1

-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

select title,genre,price "expensive" from Books
where genre = 'Fantasy'
order by expensive desc
limit 3

-- 6) Retrieve the total quantity of books sold by each author:
select author, sum(quantity) "total_books" from Books b join Orders o 
on b.book_id = o.book_id
group by author


-- 7) List the cities where customers who spent over $30 are located:

select distinct name, city, total_amount from Customers c join Orders o
on c.customer_id = o.customer_id 
where total_amount > 30

-- 8) Find the customer who spent the most on orders

select c.customer_id, name, sum(total_amount) "most_spent" from Customers c join Orders o 
on c.customer_id = o.customer_id
group by  c.customer_id, name
order by most_spent desc 
limit 1

--9) Calculate the stock remaining after fulfilling all orders:

select count(distinct title) from Books
--each book has its own stock 
--remaining stock = stock - order sold
-- left join cuz books may have 0 orders

select b.Book_id,title, stock , coalesce(sum(quantity),0) "order_quantity",
stock - coalesce(sum(quantity),0) "Remaining_Stock" from 
Books b left join Orders o 
on b.book_id = o.book_id
group by b.Book_id,title, stock 
order by stock desc

--or

SELECT b.Book_ID, b.Title, b.Stock - COALESCE(SUM(o.Quantity), 0) AS Remaining_Stock
FROM Books b
LEFT JOIN Orders o ON b.Book_ID = o.Book_ID
GROUP BY b.Book_ID;






















