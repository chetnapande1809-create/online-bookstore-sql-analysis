# 📚 Online Book Store – SQL Data Analysis Project

## 📌 Project Overview

This project focuses on analyzing an Online Book Store database using PostgreSQL.

The database contains three main tables: Books, Customers, and Orders. SQL queries are used to explore book inventory, customer information, order details, sales performance, and revenue generation.

## 🎯 Project Objectives

- Analyze book inventory and available stock.
- Identify customer purchasing patterns.
- Analyze order details and sales performance.
- Calculate total revenue generated.
- Identify popular books and genres.
- Analyze customer spending.
- Understand relationships between database tables.

## 🗂️ Database Structure

The project contains three tables:

**1. Books Table**
- Book_ID (Primary Key)
- Title
- Author
- Genre
- Published_year
- Price
- Stock

**2. Customers Table**
- Customer_ID (Primary Key)
- Name
- Email
- Phone
- City
- Country

**3. Orders Table**
- Order_ID (Primary Key)
- Customer_ID (Foreign Key)
- Book_ID (Foreign Key)
- Order_Date
- Quantity
- Total_Amount

## 🔗 Entity Relationship Diagram (ERD)

The ERD represents the relationships between Books, Customers, and Orders tables.

![Online Book Store ERD](ERD/Online_Bookstore_ERD.png)

## 🛠️ Tools & Technologies

- PostgreSQL
- SQL
- pgAdmin 4
- CSV Data Import
- Entity Relationship Diagram (ERD)

## 📊 SQL Analysis & Queries

### Basic SQL Queries
1. Retrieve all books in the Fiction genre.
2. Find books published after 1950.
3. List customers from Canada.
4. Show orders placed in November 2023.
5. Calculate total available book stock.
6. Find the most expensive book.
7. Retrieve orders with quantities greater than one.
8. Find orders with a total amount exceeding $20.
9. List all available book genres.
10. Find the book with the lowest stock.
11. Calculate total revenue generated from orders.

### Advanced SQL Queries
1. Calculate total books sold by each genre.
2. Find the average price of Fantasy books.
3. Identify customers who placed at least two orders.
4. Find the most frequently ordered book.
5. Retrieve the top three most expensive Fantasy books.
6. Calculate books sold by each author.
7. Identify cities of customers with orders above $30.
8. Find the customer who spent the most.
9. Calculate remaining stock after fulfilling orders.

## 💡 Key Business Analysis Areas

- Revenue generation
- Customer purchasing behavior
- Popular book genres
- Best-selling books
- Author-wise sales
- Inventory management
- Customer spending patterns

## 📁 Project Structure

```text
online-bookstore-sql-analysis/
│
├── SQL/
│   └── Online_Bookstore_Analysis.sql
│
├── ERD/
│   └── Online_Bookstore_ERD.png
│
├── Dataset/
│   ├── Books.csv
│   ├── Customers.csv
│   └── Orders.csv
│
└── README.md
```

## 🚀 How to Run This Project

1. Install PostgreSQL and pgAdmin 4.
2. Create or open a PostgreSQL database.
3. Open the SQL script in pgAdmin Query Tool.
4. Import the Books, Customers, and Orders CSV files.
5. Execute the SQL queries.
6. Review the results to understand bookstore performance.

Note: Update the CSV file paths in the COPY statements according to your computer's file locations.

## 👩‍💻 Author

**Chetna Pande**

Aspiring Data Analyst

Skills: SQL | PostgreSQL | Data Analysis | Database Management

## ⭐ Conclusion

This project demonstrates practical SQL skills through database creation, table relationships, data importing, and business-focused data analysis.

It is part of my learning journey in data analytics and database management.

If you find this project useful, feel free to star ⭐ this repository!
