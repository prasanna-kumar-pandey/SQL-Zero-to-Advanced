-- Day 088 · User-Defined Functions, PIVOT and Dynamic SQL — PIVOT and UNPIVOT
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT Category, [1] AS Jan, [2] AS Feb, [3] AS Mar, [4] AS Apr, [5] AS May, [6] AS Jun
FROM (
    SELECT p.Category, MONTH(o.OrderDate) AS MonthNo, o.Sales
    FROM Orders AS o JOIN Products AS p ON o.ProductID = p.ProductID
) AS src
PIVOT (SUM(Sales) FOR MonthNo IN ([1], [2], [3], [4], [5], [6])) AS pvt;

SELECT FirstName, Detail, Value
FROM (SELECT FirstName, CAST(City AS VARCHAR(50)) AS City, CAST(Country AS VARCHAR(50)) AS Country FROM Customers) AS c
UNPIVOT (Value FOR Detail IN (City, Country)) AS u;
