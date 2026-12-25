-- Day 037 · FULL JOIN — FULL JOIN in MySQL style
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Emulate FULL JOIN with LEFT + RIGHT and UNION (works in every database)
SELECT p.ProductName, o.OrderID
FROM Products AS p LEFT JOIN Orders AS o ON p.ProductID = o.ProductID
UNION
SELECT p.ProductName, o.OrderID
FROM Products AS p RIGHT JOIN Orders AS o ON p.ProductID = o.ProductID;
