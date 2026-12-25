-- Day 040 · CROSS JOIN: Every Combination — All customer–product combinations
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.FirstName, p.ProductName
FROM Customers AS c
CROSS JOIN Products AS p
ORDER BY c.FirstName, p.ProductName;
