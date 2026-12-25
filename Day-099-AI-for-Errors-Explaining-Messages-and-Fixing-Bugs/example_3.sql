-- Day 099 · AI for Errors: Explaining Messages and Fixing Bugs — Finding a logic bug: integer division and NULL comparison
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Bug report: "percentage of delivered orders shows 0" and "no customers without score found"
-- Buggy:
SELECT SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) / COUNT(*) * 100 AS PctDelivered FROM Orders;
SELECT FirstName FROM Customers WHERE Score = NULL;
-- Fixed (decimal arithmetic; IS NULL):
SELECT ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) / COUNT(*), 1) AS PctDelivered FROM Orders;
SELECT FirstName FROM Customers WHERE Score IS NULL;
