/*
===============================================================================
 ShopDB : the practice database used in every day of this course
 Engine : Microsoft SQL Server (Express / Developer edition, 2019 or newer)
===============================================================================
 What it creates
   - Database  ShopDB
   - Tables    Customers, Employees, Products, Orders, OrdersArchive

 How to run
   1. Open SQL Server Management Studio (SSMS) or Azure Data Studio.
   2. Connect to your server (for SQL Server Express: localhost\SQLEXPRESS).
   3. Open this file and press Execute (F5).

 Warning: if a database called ShopDB already exists, it is DELETED and
          created again. Run this script any time you want a fresh copy.
===============================================================================
*/

USE master;
GO

IF DB_ID('ShopDB') IS NOT NULL
BEGIN
    ALTER DATABASE ShopDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ShopDB;
END;
GO

CREATE DATABASE ShopDB;
GO

USE ShopDB;
GO

-- ===== TABLES =====

-- Customers: people who buy from the shop
CREATE TABLE Customers (
    CustomerID  INT          NOT NULL,
    FirstName   VARCHAR(50)  NOT NULL,
    LastName    VARCHAR(50)  NULL,
    City        VARCHAR(50)  NULL,
    Country     VARCHAR(50)  NULL,
    Score       INT          NULL,
    JoinDate    DATE         NULL,
    CONSTRAINT PK_Customers PRIMARY KEY (CustomerID)
);

INSERT INTO Customers (CustomerID, FirstName, LastName, City, Country, Score, JoinDate) VALUES
    (1,  'Aarav', 'Sharma',  'Delhi',    'India',   820,  '2023-01-15'),
    (2,  'Priya', 'Verma',   'Mumbai',   'India',   640,  '2023-03-02'),
    (3,  'John',  'Miller',  'New York', 'USA',     900,  '2023-02-20'),
    (4,  'Sara',  NULL,      'London',   'UK',      450,  '2023-06-11'),
    (5,  'Rahul', 'Gupta',   'Pune',     'India',   NULL, '2023-07-08'),
    (6,  'Emma',  'Schulz',  'Berlin',   'Germany', 710,  '2023-09-19'),
    (7,  'Neha',  'Singh',   'Delhi',    'India',   380,  '2024-01-05'),
    (8,  'Liam',  'Brown',   'Chicago',  'USA',     560,  '2024-02-14'),
    (9,  'Kavya', 'Iyer',    'Chennai',  'India',   990,  '2024-03-30'),
    (10, 'Lukas', 'Weber',   'Munich',   'Germany', NULL, '2024-05-22');

-- Employees: staff of the shop (ManagerID points to another employee)
CREATE TABLE Employees (
    EmployeeID  INT          NOT NULL,
    FirstName   VARCHAR(50)  NOT NULL,
    LastName    VARCHAR(50)  NOT NULL,
    Department  VARCHAR(50)  NOT NULL,
    BirthDate   DATE         NULL,
    Gender      CHAR(1)      NULL,
    Salary      INT          NULL,
    ManagerID   INT          NULL,
    CONSTRAINT PK_Employees PRIMARY KEY (EmployeeID)
);

INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, BirthDate, Gender, Salary, ManagerID) VALUES
    (1, 'Rajesh', 'Mehta',    'Management', '1975-04-12', 'M', 150000, NULL),
    (2, 'Anita',  'Rao',      'Sales',      '1985-08-23', 'F', 85000,  1),
    (3, 'Vikram', 'Joshi',    'Sales',      '1990-11-02', 'M', 72000,  2),
    (4, 'Sneha',  'Patil',    'Sales',      '1993-02-17', 'F', 68000,  2),
    (5, 'Arjun',  'Nair',     'IT',         '1988-06-30', 'M', 95000,  1),
    (6, 'Pooja',  'Das',      'IT',         '1995-09-14', 'F', 61000,  5),
    (7, 'Karan',  'Malhotra', 'Marketing',  '1987-12-05', 'M', 78000,  1),
    (8, 'Meera',  'Kapoor',   'HR',         '1992-03-21', 'F', 59000,  1);

-- Products: what the shop sells (prices in rupees)
CREATE TABLE Products (
    ProductID    INT          NOT NULL,
    ProductName  VARCHAR(50)  NOT NULL,
    Category     VARCHAR(50)  NOT NULL,
    Price        INT          NOT NULL,
    CONSTRAINT PK_Products PRIMARY KEY (ProductID)
);

INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
    (101, 'Laptop',       'Electronics', 55000),
    (102, 'Smartphone',   'Electronics', 25000),
    (103, 'Headphones',   'Accessories', 2500),
    (104, 'Keyboard',     'Accessories', 1200),
    (105, 'Office Chair', 'Furniture',   8500),
    (106, 'Study Table',  'Furniture',   6500),
    (107, 'Water Bottle', 'Accessories', 400),
    (108, 'Smart Watch',  'Electronics', 12000);

-- Orders: orders of 2025 (SalesPersonID is the employee who handled the order)
CREATE TABLE Orders (
    OrderID        INT          NOT NULL,
    ProductID      INT          NOT NULL,
    CustomerID     INT          NOT NULL,
    SalesPersonID  INT          NULL,
    OrderDate      DATE         NOT NULL,
    ShipDate       DATE         NULL,
    OrderStatus    VARCHAR(20)  NOT NULL,
    ShipCity       VARCHAR(50)  NULL,
    Quantity       INT          NOT NULL,
    Sales          INT          NOT NULL,
    CreatedAt      DATETIME2    NOT NULL,
    CONSTRAINT PK_Orders PRIMARY KEY (OrderID)
);

INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, ShipDate, OrderStatus, ShipCity, Quantity, Sales, CreatedAt) VALUES
    (1001, 101, 1, 3, '2025-01-05', '2025-01-08', 'Delivered', 'Delhi',    1, 55000, '2025-01-05 10:15:00'),
    (1002, 103, 2, 4, '2025-01-12', '2025-01-15', 'Delivered', 'Mumbai',   2, 5000,  '2025-01-12 14:30:00'),
    (1003, 102, 3, 2, '2025-01-20', '2025-01-27', 'Delivered', 'New York', 1, 25000, '2025-01-20 09:05:00'),
    (1004, 104, 1, 3, '2025-02-03', '2025-02-05', 'Delivered', 'Delhi',    3, 3600,  '2025-02-03 18:45:00'),
    (1005, 105, 6, 4, '2025-02-14', '2025-02-20', 'Shipped',   'Berlin',   1, 8500,  '2025-02-14 11:20:00'),
    (1006, 108, 9, 3, '2025-02-25', '2025-03-01', 'Delivered', 'Chennai',  2, 24000, '2025-02-25 16:10:00'),
    (1007, 107, 5, 4, '2025-03-03', NULL,         'Cancelled', 'Pune',     5, 2000,  '2025-03-03 08:00:00'),
    (1008, 101, 3, 2, '2025-03-10', '2025-03-18', 'Delivered', 'New York', 1, 55000, '2025-03-10 13:40:00'),
    (1009, 103, 7, 3, '2025-03-22', '2025-03-25', 'Delivered', 'Delhi',    1, 2500,  '2025-03-22 19:25:00'),
    (1010, 102, 4, 2, '2025-04-02', '2025-04-09', 'Shipped',   'London',   2, 50000, '2025-04-02 07:55:00'),
    (1011, 105, 2, 4, '2025-04-15', '2025-04-19', 'Delivered', 'Mumbai',   2, 17000, '2025-04-15 12:00:00'),
    (1012, 108, 8, 2, '2025-04-28', NULL,         'Pending',   'Chicago',  1, 12000, '2025-04-28 21:10:00'),
    (1013, 104, 9, 3, '2025-05-06', '2025-05-08', 'Delivered', 'Chennai',  4, 4800,  '2025-05-06 10:30:00'),
    (1014, 101, 6, 4, '2025-05-19', NULL,         'Pending',   'Berlin',   1, 55000, '2025-05-19 15:45:00'),
    (1015, 103, 1, 3, '2025-06-01', '2025-06-04', 'Shipped',   'Delhi',    3, 7500,  '2025-06-01 09:20:00'),
    (1016, 102, 5, 2, '2025-06-11', '2025-06-14', 'Delivered', 'Pune',     1, 25000, '2025-06-11 17:35:00');

-- OrdersArchive: older orders (same columns as Orders; one order appears in both tables)
CREATE TABLE OrdersArchive (
    OrderID        INT          NOT NULL,
    ProductID      INT          NOT NULL,
    CustomerID     INT          NOT NULL,
    SalesPersonID  INT          NULL,
    OrderDate      DATE         NOT NULL,
    ShipDate       DATE         NULL,
    OrderStatus    VARCHAR(20)  NOT NULL,
    ShipCity       VARCHAR(50)  NULL,
    Quantity       INT          NOT NULL,
    Sales          INT          NOT NULL,
    CreatedAt      DATETIME2    NOT NULL
);

INSERT INTO OrdersArchive (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, ShipDate, OrderStatus, ShipCity, Quantity, Sales, CreatedAt) VALUES
    (901,  101, 1, 3, '2024-10-05', '2024-10-08', 'Delivered', 'Delhi',    1, 52000, '2024-10-05 11:00:00'),
    (902,  102, 2, 4, '2024-11-11', '2024-11-14', 'Delivered', 'Mumbai',   1, 24000, '2024-11-11 15:20:00'),
    (903,  103, 3, 2, '2024-11-25', '2024-11-29', 'Delivered', 'New York', 2, 4800,  '2024-11-25 10:45:00'),
    (904,  105, 9, 3, '2024-12-10', '2024-12-15', 'Delivered', 'Chennai',  1, 8000,  '2024-12-10 09:30:00'),
    (905,  108, 6, 4, '2024-12-20', NULL,         'Cancelled', 'Berlin',   1, 11500, '2024-12-20 18:05:00'),
    (1001, 101, 1, 3, '2025-01-05', '2025-01-08', 'Delivered', 'Delhi',    1, 55000, '2025-01-05 10:15:00');

-- Quick check: how many rows are in each table?
SELECT 'Customers' AS TableName, COUNT(*) AS NumberOfRows FROM Customers
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrdersArchive', COUNT(*) FROM OrdersArchive;
