-- Day 022 · UPDATE: Changing Existing Rows — Update one row and several columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Check first
SELECT * FROM Customers WHERE CustomerID = 4;

UPDATE Customers
SET LastName = 'Khan',
    Score = 500
WHERE CustomerID = 4;

SELECT * FROM Customers WHERE CustomerID = 4;
