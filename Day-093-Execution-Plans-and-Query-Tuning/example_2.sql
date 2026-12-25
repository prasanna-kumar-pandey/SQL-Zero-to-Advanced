-- Day 093 · Execution Plans and Query Tuning — Measuring reads and time
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
SELECT c.Country, SUM(o.Sales) AS Sales
FROM Orders AS o JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY c.Country;
SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
-- Look at the Messages tab: "logical reads" per table
