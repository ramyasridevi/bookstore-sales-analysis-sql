# 📚 Online Bookstore SQL Analysis

## 📌 Project Overview
This project analyzes an online bookstore dataset using SQL to uncover insights about sales performance, customer behavior, and inventory trends. The analysis answers real-world business questions using SQL concepts such as joins, aggregations, subqueries, window functions, and CTEs.


## 📂 Dataset Description

The dataset consists of three CSV files:

### Books.csv
- book_id – Unique identifier for each book
- title – Title of the book
- author – Author name
- genre – Category of the book
- publisher – Publishing company
- year – Year of publication
- price – Price of the book
- stock – Number of books available in inventory

### Customers.csv
- customer_id – Unique identifier for each customer
- name – Customer name
- email – Email address
- phone – Phone number
- city – City of the customer
- country – Country of the customer

### Orders.csv
- order_id – Unique order identifier
- customer_id – Customer placing the order
- book_id – Book purchased
- order_date – Date when the order was placed
- quantity – Number of books purchased
- total_amount – Total price of the order

---

## 📊 Business Questions Solved

The SQL queries in this project answer important business questions such as:

### Book Analysis
- Top selling books
- Books generating the highest revenue
- Books with high sales but low stock
- Books that have never been ordered

### Customer Analysis
- Customers who purchase most frequently
- Customers who spent more than the average order value

### Sales Analysis
- Monthly revenue analysis
- Total books sold
- Average books per order

### Inventory Insights
- Books that need restocking
- Popular genres generating the most revenue

---

## 🧠 SQL Concepts Used

This project demonstrates the use of several important SQL concepts:

- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- HAVING
- Aggregate Functions (SUM, COUNT, AVG)
- Subqueries
- Window Functions (RANK, DENSE_RANK, FIRST_VALUE, LAST_VALUE)
- Common Table Expressions (CTEs)
- Date functions (DATE_TRUNC, TO_CHAR)

---

## 📁 Project Structure

online-bookstore-sql-analysis

dataset/
- books.csv
- customers.csv
- orders.csv

sql_queries/
- basic_queries.sql
- advanced_queries.sql

README.md

---

## 📈 Key Insights

- Certain genres contribute significantly more revenue than others.
- A small group of customers places the majority of orders.
- Some high-demand books have very low remaining stock.
- Monthly sales trends help understand purchasing patterns.

---

## 🛠 Tools Used

- PostgreSQL
- SQL
- Excel (CSV dataset)
- GitHub

---

## 🎯 Skills Demonstrated

- SQL data analysis
- Data aggregation
- Business problem solving
- Data exploration
- Analytical thinking

---

## 👩‍💻 Author

Ramya Sridevi Padala
(Aspiring Data Analyst)
