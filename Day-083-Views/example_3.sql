-- Day 083 · Views — A monthly summary view and changing it
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] CREATE OR ALTER
CREATE OR ALTER VIEW vw_MonthlySales AS
SELECT DATETRUNC(month, OrderDate) AS MonthStart, COUNT(*) AS Orders, SUM(Sales) AS Sales
FROM Orders
GROUP BY DATETRUNC(month, OrderDate);
GO
SELECT * FROM vw_MonthlySales ORDER BY MonthStart;
GO
CREATE OR ALTER VIEW vw_MonthlySales AS          -- change the definition: exclude cancelled orders
SELECT DATETRUNC(month, OrderDate) AS MonthStart, COUNT(*) AS Orders, SUM(Sales) AS Sales
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY DATETRUNC(month, OrderDate);
GO
SELECT * FROM vw_MonthlySales ORDER BY MonthStart;
DROP VIEW vw_MonthlySales;
