-- Project Name: Data Digger
-- E-Commerce Store Database

CREATE DATABASE Data_Digger;

USE Data_Digger;

-- Create Customers Table

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

-- Insert sample customers

INSERT INTO Customers
(CustomerID, Name, Email, Address)
VALUES
(1, 'Alice', 'alice@example.com', 'Ahmedabad'),
(2, 'Bob', 'bob@example.com', 'Surat'),
(3, 'Charlie', 'charlie@example.com', 'Vadodara'),
(4, 'David', 'david@example.com', 'Rajkot'),
(5, 'Emma', 'emma@example.com', 'Gandhinagar'),
(6, 'John', 'john@example.com', 'Mumbai');

-- Display all customers

SELECT * FROM Customers;

-- Update customer address

UPDATE Customers
SET Address = 'Ahmedabad'
WHERE CustomerID = 2;

SELECT * FROM Customers;

-- Delete a customer

DELETE FROM Customers
WHERE CustomerID = 6;

SELECT * FROM Customers;

-- Display customer named Alice

SELECT * FROM Customers
WHERE Name = 'Alice';

-- Create Orders Table

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

-- Insert sample orders

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, CURDATE() - INTERVAL 5 DAY, 1500),
(102, 2, CURDATE() - INTERVAL 10 DAY, 2500),
(103, 3, CURDATE() - INTERVAL 15 DAY, 800),
(104, 4, CURDATE() - INTERVAL 20 DAY, 3500),
(105, 5, CURDATE() - INTERVAL 40 DAY, 1200),
(106, 1, CURDATE() - INTERVAL 2 DAY, 2000);

-- Display all orders

SELECT * FROM Orders;

-- Retrieve orders of a specific customer

SELECT * FROM Orders
WHERE CustomerID = 1;

-- Update order amount

UPDATE Orders
SET TotalAmount = 3000
WHERE OrderID = 102;

SELECT * FROM Orders;

-- Delete a specific order

DELETE FROM Orders
WHERE OrderID = 106;

SELECT * FROM Orders;

-- Display orders from the last 30 days

SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY
AND OrderDate <= CURDATE();

-- Aggregate functions

SELECT
    MAX(TotalAmount) AS HighestAmount,
    MIN(TotalAmount) AS LowestAmount,
    AVG(TotalAmount) AS AverageAmount
FROM Orders;

-- Create Products Table

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

-- Insert sample products

INSERT INTO Products
(ProductID, ProductName, Price, Stock)
VALUES
(201, 'Headphones', 1500, 25),
(202, 'Keyboard', 1000, 30),
(203, 'Mouse', 800, 40),
(204, 'Smartwatch', 3500, 15),
(205, 'Power Bank', 1200, 20),
(206, 'USB Cable', 300, 0);

-- Display all products

SELECT * FROM Products;

-- Sort products by price

SELECT * FROM Products
ORDER BY Price DESC;

-- Update product price

UPDATE Products
SET Price = 1500
WHERE ProductID = 202;

SELECT * FROM Products;

-- Delete out-of-stock product

DELETE FROM Products
WHERE ProductID = 206 AND Stock = 0;

SELECT * FROM Products;

-- Display products within a price range

SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Highest and lowest product price

SELECT
    MAX(Price) AS HighestPrice,
    MIN(Price) AS LowestPrice
FROM Products;

SELECT * FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
OR Price = (SELECT MIN(Price) FROM Products);

-- Create OrderDetails Table

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10,2),
    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);

-- Insert sample order details

INSERT INTO OrderDetails
(OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 101, 201, 1, 1500),
(2, 102, 202, 2, 3000),
(3, 103, 203, 1, 800),
(4, 104, 204, 1, 3500),
(5, 105, 205, 1, 1200);

-- Display all order details

SELECT * FROM OrderDetails;

-- Retrieve details of a specific order

SELECT * FROM OrderDetails
WHERE OrderID = 102;

-- Calculate total revenue

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

-- Top 3 most ordered products

SELECT
    ProductID,
    SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC, ProductID ASC
LIMIT 3;

-- Count sales of a specific product

SELECT
    ProductID,
    COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 202
GROUP BY ProductID;

-- Verify all tables

SHOW TABLES;

-- Verify Customers Table
SELECT * FROM Customers;

-- Verify Orders Table
SELECT * FROM Orders;

-- Verify Products Table
SELECT * FROM Products;

-- Verify OrderDetails Table
SELECT * FROM OrderDetails;

-- Verify table structure

SHOW CREATE TABLE Customers;

SHOW CREATE TABLE Orders;

SHOW CREATE TABLE Products;

SHOW CREATE TABLE OrderDetails;

-- Final project summary

SELECT
    (SELECT COUNT(*) FROM Customers) AS TotalCustomers,
    (SELECT COUNT(*) FROM Orders) AS TotalOrders,
    (SELECT COUNT(*) FROM Products) AS TotalProducts,
    (SELECT SUM(Quantity) FROM OrderDetails) AS UnitsSold,
    (SELECT SUM(SubTotal) FROM OrderDetails) AS TotalRevenue;