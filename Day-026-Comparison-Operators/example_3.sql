-- Day 026 · Comparison Operators — Comparing two columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders that took more than 5 days to ship
SELECT OrderID, OrderDate, ShipDate
FROM Orders
WHERE ShipDate > DATEADD(day, 5, OrderDate);

-- Orders where the unit price is above 20,000
SELECT OrderID, Sales, Quantity
FROM Orders
WHERE Sales > 20000 * Quantity;
