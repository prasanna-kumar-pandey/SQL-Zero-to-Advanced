-- Day 036 · RIGHT JOIN — The same result with LEFT JOIN (tables swapped)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT p.ProductID, p.ProductName, o.OrderID
FROM Products AS p
LEFT JOIN Orders AS o
    ON o.ProductID = p.ProductID
ORDER BY p.ProductID;
