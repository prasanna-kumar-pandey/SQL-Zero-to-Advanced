-- Day 045 · EXCEPT — Testing that two queries give the same result
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- If both EXCEPTs return no rows, the two queries are equivalent
SELECT CustomerID FROM Customers WHERE Score > 500
EXCEPT
SELECT CustomerID FROM Customers WHERE NOT (Score <= 500);

SELECT CustomerID FROM Customers WHERE NOT (Score <= 500)
EXCEPT
SELECT CustomerID FROM Customers WHERE Score > 500;
