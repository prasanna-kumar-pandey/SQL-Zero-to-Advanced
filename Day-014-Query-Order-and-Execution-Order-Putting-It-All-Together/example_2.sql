-- Day 014 · Query Order and Execution Order: Putting It All Together — Aliases work in ORDER BY but not in WHERE
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Works: ORDER BY runs after SELECT
SELECT ProductName, Price * 1.18 AS PriceWithGST
FROM Products
ORDER BY PriceWithGST;

-- Error if you try:  WHERE PriceWithGST > 10000
-- Fix: repeat the expression in WHERE
SELECT ProductName, Price * 1.18 AS PriceWithGST
FROM Products
WHERE Price * 1.18 > 10000;
