-- Day 036 · RIGHT JOIN — RIGHT JOIN keeps all products
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT p.ProductID, p.ProductName, o.OrderID
FROM Orders AS o
RIGHT JOIN Products AS p
    ON o.ProductID = p.ProductID
ORDER BY p.ProductID;     -- Study Table (106) has no order: OrderID is NULL
