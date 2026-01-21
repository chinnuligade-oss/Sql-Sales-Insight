use sales
Go
-----Sales Insights Database — SQL Portfolio Project  
----Designed and implemented a relational 
----database to analyze product sales performance. 
Built tables, loaded
-----sample data, and wrote analytical SQL queries to uncover 
trends such 
-----as top‑selling products, monthly revenue, customer behavior, 
and regional performance.

----Skills demonstrated:  
----SQL, Joins, Group By, Window Functions,
-----Data Modeling, Business Analytics

Customers(CustomerID, Name, City)
Products(ProductID, ProductName, Category, Price)
Sales(SaleID, CustomerID, ProductID, Quantity, SaleDate)

CREATE TABLE Customers 
( CustomerID INT PRIMARY KEY, 
Name VARCHAR(50),
City VARCHAR(50) );


CREATE TABLE Products
( ProductID INT PRIMARY KEY, 
ProductName VARCHAR(50),
Category VARCHAR(50),
Price DECIMAL(10,2) ); 


CREATE TABLE Sales
( SaleID INT PRIMARY KEY, 
CustomerID INT,
ProductID INT, 
Quantity INT, 
SaleDate DATE, 
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
FOREIGN KEY (ProductID) REFERENCES Products(ProductID) );

INSERT INTO Customers VALUES
(1, 'John Doe', 'Seattle'),
(2, 'Emily Clark', 'Bellevue'),
(3, 'Michael Lee', 'Redmond');

INSERT INTO Products VALUES 
(1, 'Laptop', 'Electronics', 900), 
(2, 'Headphones', 'Electronics', 120), 
(3, 'Office Chair', 'Furniture', 250);

INSERT INTO Sales VALUES 
(1, 1, 1, 1, '2024-01-10'),
(2, 2, 2, 2, '2024-01-12'),
(3, 3, 3, 1, '2024-01-15'),
(4, 1, 2, 1, '2024-02-01');

select * from customers;

select * from products;

select * from sales;

----TOTAL REVENUE

SELECT SUM(p.Price * s.Quantity) AS TotalRevenue 
FROM Sales s JOIN Products p ON s.ProductID = p.ProductID;

-----TOP SELLING PRODUCTS

SELECT p.ProductName, 
SUM(s.Quantity) AS TotalSold 
FROM Sales s JOIN Products p ON s.ProductID = p.ProductID 
GROUP BY p.ProductName 
ORDER BY TotalSold 
DESC LIMIT 1;

SELECT TOP 1 p.ProductName,
SUM(s.Quantity) AS TotalSold
FROM Sales s JOIN Products p ON s.ProductID = p.ProductID 
GROUP BY p.ProductName 
ORDER BY TotalSold DESC;

-----MONTHLY REVENUE SALES

SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS Month,
SUM(p.Price * s.Quantity) AS Revenue 
FROM Sales s JOIN Products p ON s.ProductID = p.ProductID 
GROUP BY Month 
ORDER BY Month;

SELECT FORMAT(SaleDate, 'yyyy-MM') 
AS Month, SUM(p.Price * s.Quantity)
AS Revenue
FROM Sales s JOIN Products p ON s.ProductID = p.ProductID 
GROUP BY FORMAT(SaleDate, 'yyyy-MM') 
ORDER BY Month;

---FASTER VERSION 
SELECT CONCAT(YEAR(SaleDate), '-', RIGHT('0' + CAST(MONTH(SaleDate)
AS VARCHAR(2)), 2)) AS Month, SUM(p.Price * s.Quantity) AS Revenue 
FROM Sales s JOIN Products p ON s.ProductID = p.ProductID
GROUP BY YEAR(SaleDate), 
MONTH(SaleDate) 
ORDER BY YEAR(SaleDate), MONTH(SaleDate);

------CUSTOMER LIFE TIME VALUE

SELECT c.Name, SUM(p.Price * s.Quantity) 
AS TotalSpent 
FROM Sales s JOIN Customers c
ON s.CustomerID = c.CustomerID 
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY c.Name 
ORDER BY TotalSpent DESC;

SELECT c.City, COUNT(s.SaleID)
AS TotalOrders 
FROM Sales s JOIN Customers c ON s.CustomerID = c.CustomerID 
GROUP BY c.City 
ORDER BY TotalOrders DESC;


------COUNT THE PRODUCTS SOLD
SELECT p.ProductName, SUM(s.Quantity) 
AS UnitsSold 
FROM Sales s JOIN Products p 
ON s.ProductID = p.ProductID 
GROUP BY p.ProductName 
ORDER BY UnitsSold DESC;

---- KPIs Section 

-- Total Customers
SELECT COUNT(*)
AS TotalCustomers 
FROM Customers;

-- Total Products
SELECT COUNT(*) 
AS TotalProducts 
FROM Products;

-- Total Sales Transactions
SELECT COUNT(*)
AS TotalSalesTransactions
FROM Sales;

-- Total Revenue
SELECT SUM(p.Price * s.Quantity) 
AS TotalRevenue
FROM Sales s JOIN Products p 
ON s.ProductID = p.ProductID;

---PRODUCT PRICE LIST

SELECT ProductName, Price 
FROM Products 
ORDER BY Price DESC;

----Total Quantity Sold Across All Products

SELECT SUM(Quantity) 
AS TotalUnitsSold
FROM Sales;
-----UNIT SOLD PER PRODUCT
SELECT p.ProductName, 
SUM(s.Quantity)
AS UnitsSold
FROM Sales s JOIN Products p
ON s.ProductID = p.ProductID 
GROUP BY p.ProductName 
ORDER BY UnitsSold DESC;






