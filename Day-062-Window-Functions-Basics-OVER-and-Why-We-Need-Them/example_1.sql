-- Day 062 · Window Functions Basics: OVER and Why We Need Them — GROUP BY vs window function
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- GROUP BY: one row per product
SELECT ProductID, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY ProductID;

-- Window: every order kept, with its product's total next to it
SELECT OrderID, ProductID, Sales,
       SUM(Sales) OVER (PARTITION BY ProductID) AS ProductTotal
FROM Orders
ORDER BY ProductID, OrderID;
