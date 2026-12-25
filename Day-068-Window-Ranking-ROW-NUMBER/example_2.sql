-- Day 068 · Window Ranking: ROW_NUMBER — Top 2 orders per customer and the latest order per customer
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT *
FROM (
    SELECT OrderID, CustomerID, Sales,
           ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY Sales DESC, OrderID) AS rn
    FROM Orders
) AS t
WHERE rn <= 2
ORDER BY CustomerID, rn;

SELECT *
FROM (
    SELECT OrderID, CustomerID, OrderDate,
           ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY OrderDate DESC) AS rn
    FROM Orders
) AS t
WHERE rn = 1;
