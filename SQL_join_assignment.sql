/* Assinment
SQL Joins
*/

create database joins_db;
use joins_db;

-- Create Customers table
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(50)
);

-- Insert Customers data
INSERT INTO Customers (Customer_ID, Customer_Name, City) VALUES
(1, 'John Smith', 'New York'),
(2, 'Mary Johnson', 'Chicago'),
(3, 'Peter Adams', 'Los Angeles'),
(4, 'Robert White', 'Houston'),
(5, 'Nancy Miller', 'Miami');

-- Create Orders table  
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    Amount DECIMAL(10,2)
);

-- Insert Orders data
INSERT INTO Orders (Order_ID, Customer_ID, Order_Date, Amount) VALUES
(101, 1, '2024-10-01', 250.00),
(102, 2, '2024-10-05', 300.00),
(103, 1, '2024-10-07', 150.00),
(104, 2, '2024-10-10', 450.00),
(105, 3, '2024-10-12', 400.00);

-- Create Payments table
CREATE TABLE Payments (
    Payment_ID VARCHAR(10) PRIMARY KEY,
    Customer_ID INT,
    Payment_Date DATE,
    Amount DECIMAL(10,2)
);

-- Insert Payments data
INSERT INTO Payments (Payment_ID, Customer_ID, Payment_Date, Amount) VALUES
('P001', 1, '2024-10-02', 250.00),
('P002', 2, '2024-10-06', 300.00),
('P003', 4, '2024-10-11', 450.00),
('P004', 2, '2024-10-15', 200.00);

-- Create Employees table
CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Manager_ID INT
);

-- Insert Employees data (based on your PDF)
INSERT INTO Employees (Employee_ID, Employee_Name, Manager_ID) VALUES
(1, 'Alex Green', NULL),
(2, 'Brian Lee', 1),
(3, 'Carol Ray', 1),
(4, 'Eva Smith', 2),
(5, 'David Kim', 2);

--  Q.1  Retrieve all customers who have placed at least one order.
select c.customer_id as cust_id,c.customer_name as cust_name,c.city
from customers c
inner join orders o on c.customer_id=o.customer_id;

-- Q.2  Retrieve all customers and their orders, including customers who have not placed any orders.

select c.customer_id as cust_id,c.customer_name as cust_name,c.city,
o.order_id,o.customer_id as cust_id,o.amount
from customers c
inner join orders o on c.customer_id=o.customer_id;

/* Q.3  Retrieve all orders and their corresponding customers, including orders 
placed by unknown customers.
*/

SELECT o.Order_ID, o.Order_Date, o.Amount, c.Customer_ID, c.Customer_Name, c.City
FROM Customers c
RIGHT JOIN Orders o ON c.Customer_ID = o.Customer_ID;

-- Q.4 Display all customers and orders, whether matched or not

SELECT c.Customer_ID AS Cust_ID, c.Customer_Name, c.City, o.Order_ID, o.Amount
FROM Customers c
LEFT JOIN Orders o 
ON c.Customer_ID = o.Customer_ID
UNION
SELECT c.Customer_ID AS Cust_ID, c.Customer_Name, c.City, o.Order_ID, o.Amount
FROM Customers c
RIGHT JOIN Orders o ON c.Customer_ID = o.Customer_ID
WHERE c.Customer_ID IS NULL;

-- Q.5 Find customers who have not placed any orders

SELECT c.Customer_ID, c.Customer_Name, c.City
FROM Customers c
LEFT JOIN Orders o 
ON c.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;

-- Q.6 Retrieve customers who made payments but did not place any orders.

SELECT DISTINCT p.Customer_ID, c.Customer_Name, c.City
FROM Payments p
INNER JOIN Customers c 
ON p.Customer_ID = c.Customer_ID
LEFT JOIN Orders o 
ON p.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;


-- Q.7 Generate a list of all possible combinations between Customers and Orders

SELECT c.Customer_Name, c.City, o.Order_ID, o.Amount
FROM Customers c
CROSS JOIN Orders o;

-- Q.8 Show all customers along with order and payment amounts in one table.

SELECT 
  c.Customer_Name, 
  c.City,
  SUM(o.Amount) AS Total_Order_Amount,
  SUM(p.Amount) AS Total_Payment_Amount
FROM Customers c
LEFT JOIN Orders o ON c.Customer_ID = o.Customer_ID
LEFT JOIN Payments p ON c.Customer_ID = p.Customer_ID
GROUP BY c.Customer_ID, c.Customer_Name, c.City;

-- Q.9 Retrieve all customers who have both placed orders and made payments.
use joins_db;
SELECT DISTINCT c.Customer_ID, c.Customer_Name, c.City
FROM Customers c
INNER JOIN Orders o ON c.Customer_ID = o.Customer_ID
INNER JOIN Payments p ON c.Customer_ID = p.Customer_ID;

-- **************
-- Complete
-- *************






