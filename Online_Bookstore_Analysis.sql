--SQL PROJECT ON ONLINE BOOK STORE
/* 3 CSV files upload -Books.csv,Customers.csv,Orders.csv.
Tables must have at least one common column with same column and same data type.
*/
--Create Tables
--Books Table
DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
   Book_ID SERIAL PRIMARY KEY,
   Title VARCHAR(100),
   Author VARCHAR(100),
   Genre VARCHAR(50),
   Published_year INT,
   Price NUMERIC(10,2),
   Stock INT
);

SELECT*FROM Books;

--Customers Table
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers(
   Customer_ID SERIAL PRIMARY KEY,
   Name VARCHAR(100),
   Email VARCHAR(100),
   Phone VARCHAR(15),
   City VARCHAR(50),
   Country VARCHAR(150)
);

SELECT*FROM Customers;

--Orders Table 
--Foreign key-REFERENCES
DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
  Order_ID SERIAL PRIMARY KEY,
  Customer_ID INT REFERENCES Customers(Customer_ID),
  Book_ID INT REFERENCES Books(Book_ID),
  Order_Date DATE,
  Quantity INT,
  Total_Amount NUMERIC(10,2)
);

SELECT * FROM Orders;

--Import Data into Books Table from Books.csv
copy Books(Book_ID,Title,Author,Genre,Published_year,Price,Stock)
FROM 'C:\Users\Books.csv'
CSV HEADER;

--Import Data into Customers Table from Customers.csv
COPY Customers(Customer_ID,Name,Email,Phone,City,Country)
FROM 'C:\Users\Customers.csv'
CSV HEADER;

--Import Data into Orders Table from Orders.csv
COPY Orders(Order_ID,Customer_ID,Book_ID,Order_Date,Quantity,Total_Amount)
FROM 'C:\Users\Orders.csv'
CSV HEADER;

SELECT*FROM Books;
SELECT*FROM Customers;
SELECT * FROM Orders;

--BASIC QUERIES
--1.Retrive all books in the 'Fiction' Genre:
 SELECT * FROM Books
 WHERE Genre='Fiction';

--2. Find books published after the year 1950:
SELECT * FROM Books
WHERE Published_year >1950;

--3.List all customers from the Canada:
SELECT * FROM Customers
WHERE Country='Canada';

--4.Show orders placed in November2023:
SELECT*FROM Orders 
WHERE Order_Date BETWEEN '2023-11-01' AND '2023-11-30' ORDER BY Order_Date;

--5.Retrive the total stock of books available:
SELECT SUM(Stock) AS Total_Stock
FROM Books;

--6.Find the details of the most expensive books:
SELECT * FROM Books 
ORDER BY Price DESC LIMIT 1;

--7.Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE Quantity>1;

--8.Retrive all orders where the total amount exceeds $20:
SELECT * FROM Orders
WHERE Total_amount>20;

--9.List all Genres available in books table:
SELECT DISTINCT Genre FROM Books;

--10.Find the book with the lowest stock:
SELECT * FROM Books ORDER BY Stock LIMIT 1;

--11.Calculate the total revenue generated from all orders:
SELECT SUM(Total_amount) AS Revenue
FROM Orders;


--ADVANCED QUERIES
--1.Retrive the total number of books sold for each Genre:
SELECT b.Genre,SUM(o.Quantity) AS Total_books_sold
FROM Orders o
JOIN Books b ON o.Book_id = b.Book_id
GROUP BY b.Genre;

--2.Find the average price of books in the "Fantasy" Genre:
SELECT AVG(Price) AS Average_price
FROM Books
WHERE Genre='Fantasy';

--3.List customers who have placed at least 2 orders:
SELECT o.Customer_id, c.Name,
COUNT(o.Order_id) AS ORDER_COUNT 
FROM Orders o
JOIN Customers c ON o.Customer_id = c.Customer_id
GROUP BY o.Customer_id,c.name
HAVING COUNT(Order_id)>=2;

--4.Find the most frequently ordered book:
SELECT Book_id,COUNT(Order_id)
AS ORDER_COUNT
FROM Orders
GROUP BY Book_id
ORDER BY ORDER_COUNT DESC LIMIT 1;

--OR with JOINs and add title

SELECT o.Book_id,b.Title,COUNT(o.Order_id)
AS ORDER_COUNT
FROM Orders o
JOIN Books b ON o.Book_id = b.Book_id
GROUP BY o.Book_id,b.Title
ORDER BY ORDER_COUNT DESC LIMIT 1;

--5.Show top 3 expensive books of 'Fantasy Genre':
SELECT * FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC LIMIT 3;

--6.Retrive the total quantity of books sold by each author:
SELECT b.Author, SUM(o.Quantity) AS Total_books_sold
FROM Orders o
JOIN Books b ON o.Book_id = b.Book_id
GROUP BY b.Author;

--7.List the cities where customers who spent over $30 are located:
SELECT DISTINCT c.City,Total_amount
FROM Orders o
JOIN Customers c ON o.Customer_id = c.Customer_id
WHERE o.Total_amount>30;

--8.Find the customer who spent the most on orders:
SELECT c.Customer_id,c.name, SUM(o.Total_amount) AS  Total_spent
FROM Orders o
JOIN Customers c ON o.Customer_id = c.Customer_id
GROUP BY c.Customer_id, c.name
ORDER BY Total_spent DESC LIMIT 1;

--9.Calculate the stock remaining after fulfiling all orders:
SELECT b.Book_id, b.Title, b.Stock,
COALESCE(SUM(o.Quantity),0) AS Order_quantity,
b.stock - COALESCE(SUM(o.Quantity),0) AS Remaining_stock
FROM Books b
LEFT JOIN Orders o ON b.Book_id = o.Book_id
GROUP BY b.Book_id
ORDER BY b.Book_id;


--END OF PROJECT











   