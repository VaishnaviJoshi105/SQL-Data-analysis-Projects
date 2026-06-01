-- =======================================================
-- SQL PORTFOLIO PROJECT: E-COMMERCE DATA ANALYSIS
-- AUTHOR: [Your Name]
-- PURPOSE: Demonstrating Table Creation, Joins, and Aggregations
-- =======================================================

-- 1. Create Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

-- 2. Create Orders Table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2)
);

-- 3. Insert Mock Data into Customers
INSERT INTO Customers (CustomerID, CustomerName, City) VALUES
(1, 'Rahul Sharma', 'Dehradun'),
(2, 'Priya Verma', 'Delhi'),
(3, 'Amit Patel', 'Mumbai'),
(4, 'Sneha Reddy', 'Bangalore');

-- 4. Insert Mock Data into Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1, '2026-05-01', 1500.00),
(102, 2, '2026-05-02', 2500.50),
(103, 1, '2026-05-03', 450.00),
(104, 3, '2026-05-04', 3200.00),
(105, 4, '2026-05-05', 999.00);

-- =======================================================
-- ANALYSIS QUERIES (Demonstrating Core SQL Skills)
-- =======================================================

-- Query A: Retrieve all customers from Dehradun
SELECT * FROM Customers 
WHERE City = 'Dehradun';

-- Query B: Calculate Total Sales Revenue across all orders
SELECT SUM(TotalAmount) AS TotalRevenue 
FROM Orders;

-- Query C: Find the total amount spent by each unique customer
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID;

-- Query D: INNER JOIN to connect Customer Names with their Orders
SELECT c.CustomerName, c.City, o.OrderID, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- Query E: Find customers who spent more than 1500 total (HAVING Clause)
SELECT CustomerID, SUM(TotalAmount) AS HighSpender
FROM Orders
GROUP BY CustomerID
HAVING SUM(TotalAmount) > 1500;
