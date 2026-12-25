-- Day 082 · CTE vs Subqueries vs Temp Tables vs Views — The same result as a temp table, reused by two queries
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] #temp tables
SELECT CustomerID, SUM(Sales) AS TotalSpent
INTO #CustomerTotals
FROM Orders
GROUP BY CustomerID;

SELECT * FROM #CustomerTotals WHERE TotalSpent > 30000;
SELECT AVG(TotalSpent) AS AvgSpent FROM #CustomerTotals;
DROP TABLE #CustomerTotals;
