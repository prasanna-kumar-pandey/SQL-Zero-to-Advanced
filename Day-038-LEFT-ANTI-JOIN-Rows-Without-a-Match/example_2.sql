-- Day 038 · LEFT ANTI JOIN: Rows Without a Match — Products never sold, three ways
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT p.ProductName
FROM Products AS p
LEFT JOIN Orders AS o ON p.ProductID = o.ProductID
WHERE o.ProductID IS NULL;

SELECT p.ProductName FROM Products AS p
WHERE NOT EXISTS (SELECT 1 FROM Orders AS o WHERE o.ProductID = p.ProductID);

SELECT ProductName FROM Products
WHERE ProductID NOT IN (SELECT ProductID FROM Orders);
