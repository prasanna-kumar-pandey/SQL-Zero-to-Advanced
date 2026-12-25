-- Day 010 · GROUP BY: Summarising Data — Count and total per group
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- How many customers in each country?
SELECT Country, COUNT(*) AS NumberOfCustomers
FROM Customers
GROUP BY Country;

-- Total sales per order status
SELECT OrderStatus, SUM(Sales) AS TotalSales, COUNT(*) AS Orders
FROM Orders
GROUP BY OrderStatus;
