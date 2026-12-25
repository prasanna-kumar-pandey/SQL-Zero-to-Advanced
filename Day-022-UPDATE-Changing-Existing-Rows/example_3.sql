-- Day 022 · UPDATE: Changing Existing Rows — UPDATE with values from another table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] UPDATE ... FROM ... JOIN form
-- Recalculate Sales from the current product price
UPDATE o
SET o.Sales = o.Quantity * p.Price
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
WHERE o.OrderStatus = 'Pending';

SELECT OrderID, Quantity, Sales, OrderStatus FROM Orders WHERE OrderStatus = 'Pending';
