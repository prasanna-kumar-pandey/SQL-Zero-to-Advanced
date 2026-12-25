-- Day 091 · Index Types: Unique, Composite, Covering, Filtered and Columnstore — A columnstore index for analytics
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT * INTO Demo_FactSales FROM Orders;
CREATE CLUSTERED COLUMNSTORE INDEX CCI_Demo_FactSales ON Demo_FactSales;
SELECT YEAR(OrderDate) AS Yr, ProductID, SUM(Sales) AS Sales     -- scans only 3 columns
FROM Demo_FactSales
GROUP BY YEAR(OrderDate), ProductID;
DROP TABLE Demo_FactSales;
