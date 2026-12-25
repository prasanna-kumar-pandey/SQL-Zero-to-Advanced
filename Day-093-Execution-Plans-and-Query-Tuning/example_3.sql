-- Day 093 · Execution Plans and Query Tuning — Showing the plan as text and using query hints carefully
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SET SHOWPLAN_TEXT ON;
GO
SELECT OrderID, Sales FROM Orders WHERE CustomerID = 3;
GO
SET SHOWPLAN_TEXT OFF;
GO
-- Hints override the optimiser: use only after measuring
SELECT o.OrderID, c.FirstName
FROM Orders AS o
INNER HASH JOIN Customers AS c ON o.CustomerID = c.CustomerID
OPTION (RECOMPILE);
