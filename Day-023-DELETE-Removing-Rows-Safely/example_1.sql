-- Day 023 · DELETE: Removing Rows Safely — Delete chosen rows after checking them
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- 1. Check
SELECT * FROM Orders WHERE OrderStatus = 'Cancelled';
-- 2. Delete
DELETE FROM Orders WHERE OrderStatus = 'Cancelled';
-- 3. Confirm
SELECT COUNT(*) AS OrdersLeft FROM Orders;
