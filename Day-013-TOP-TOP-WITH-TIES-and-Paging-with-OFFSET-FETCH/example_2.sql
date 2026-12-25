-- Day 013 · TOP, TOP WITH TIES and Paging with OFFSET-FETCH — TOP WITH TIES
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] (PostgreSQL 13+: FETCH FIRST 1 ROWS WITH TIES)
-- Orders with the highest Sales; 55,000 appears three times
SELECT TOP 1 WITH TIES OrderID, Sales
FROM Orders
ORDER BY Sales DESC;
