-- Day 084 · CTAS and Temporary Tables — A step-by-step job with temp tables
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] #temp tables
SELECT * INTO #Step1_Clean FROM Orders WHERE OrderStatus <> 'Cancelled';
SELECT CustomerID, SUM(Sales) AS Spent INTO #Step2_Totals FROM #Step1_Clean GROUP BY CustomerID;
CREATE INDEX IX_Totals_Spent ON #Step2_Totals (Spent);
SELECT c.FirstName, t.Spent
FROM #Step2_Totals AS t JOIN Customers AS c ON c.CustomerID = t.CustomerID
ORDER BY t.Spent DESC;
DROP TABLE #Step1_Clean;
DROP TABLE #Step2_Totals;
