-- Project: Data Transformer

CREATE DATABASE Data_Transformer;

USE Data_Transformer;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    RegistrationDate DATE
);

SHOW TABLES;

DESC Customers;

INSERT INTO Customers VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');

SELECT * FROM Customers;

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

SHOW TABLES;

DESC Orders;

INSERT INTO Orders VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

SELECT * FROM Orders;

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

SHOW TABLES;

DESC Employees;

INSERT INTO Employees VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

SELECT * FROM Employees;

-- Query 1: INNER JOIN

SELECT Customers.CustomerID,
       Customers.FirstName,
       Customers.LastName,
       Orders.OrderID,
       Orders.OrderDate,
       Orders.TotalAmount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- Query 2: LEFT JOIN

SELECT Customers.CustomerID,
       Customers.FirstName,
       Customers.LastName,
       Orders.OrderID,
       Orders.OrderDate,
       Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- Query 3: RIGHT JOIN

SELECT Customers.CustomerID,
       Customers.FirstName,
       Customers.LastName,
       Orders.OrderID,
       Orders.OrderDate,
       Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- Query 4: FULL OUTER JOIN

SELECT Customers.CustomerID,
       Customers.FirstName,
       Customers.LastName,
       Orders.OrderID,
       Orders.OrderDate,
       Orders.TotalAmount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID

UNION ALL

SELECT Orders.CustomerID,
       Customers.FirstName,
       Customers.LastName,
       Orders.OrderID,
       Orders.OrderDate,
       Orders.TotalAmount
FROM Customers
RIGHT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Customers.CustomerID IS NULL;

SELECT AVG(TotalAmount) AS AverageAmount
FROM Orders;

-- Query 5: Customers with above-average orders

SELECT CustomerID, FirstName, LastName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount > (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);

SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- Query 6: Employees with above-average salary

SELECT EmployeeID, FirstName, LastName,
       Department, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- Query 7: Extract Year and Month

SELECT OrderID,
       OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;

-- Query 8: Difference between two dates

SELECT OrderID,
       OrderDate,
       CURDATE() AS CurrentDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

-- Query 9: Format Order Date

SELECT OrderID,
       OrderDate,
       DATE_FORMAT(OrderDate, '%d-%b-%Y')
       AS FormattedDate
FROM Orders;

-- Query 10: Combine FirstName and LastName

SELECT CustomerID,
       FirstName,
       LastName,
       CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- Query 11: Replace part of a string

SELECT CustomerID,
       FirstName,
       REPLACE(FirstName, 'John', 'Jonathan')
       AS UpdatedFirstName
FROM Customers;

-- Query 12: Uppercase and Lowercase

SELECT CustomerID,
       UPPER(FirstName) AS UpperFirstName,
       LOWER(LastName) AS LowerLastName
FROM Customers;

-- Query 13: Trim extra spaces from Email

SELECT CustomerID,
       Email,
       TRIM(Email) AS CleanedEmail
FROM Customers;

-- Query 14: Calculate Running Total

SELECT OrderID,
       OrderDate,
       TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate, OrderID
           ROWS UNBOUNDED PRECEDING
       ) AS RunningTotal
FROM Orders
ORDER BY OrderDate, OrderID;

-- Query 15: Rank Orders by TotalAmount

SELECT OrderID,
       CustomerID,
       TotalAmount,
       RANK() OVER (
           ORDER BY TotalAmount DESC
       ) AS OrderRank
FROM Orders
ORDER BY OrderRank;

-- Query 16: Assign Discount using CASE

SELECT OrderID,
       CustomerID,
       TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10%'
           WHEN TotalAmount > 500 THEN '5%'
           ELSE '0%'
       END AS Discount
FROM Orders;

-- Query 17: Categorize Employee Salaries

SELECT EmployeeID,
       FirstName,
       LastName,
       Department,
       Salary,
       CASE
           WHEN Salary >= 55000 THEN 'High'
           WHEN Salary >= 40000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;