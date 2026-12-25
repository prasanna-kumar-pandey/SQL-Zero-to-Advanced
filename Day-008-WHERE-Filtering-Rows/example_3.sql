-- Day 008 · WHERE: Filtering Rows — WHERE with a calculated condition
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Orders where each unit cost more than 10,000
SELECT OrderID, Sales, Quantity, Sales / Quantity AS UnitPrice
FROM Orders
WHERE Sales / Quantity > 10000;
