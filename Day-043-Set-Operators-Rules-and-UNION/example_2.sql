-- Day 043 · Set Operators Rules and UNION — Adding a source column
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT 'Customer' AS PersonType, FirstName, Country AS Info FROM Customers
UNION
SELECT 'Employee', FirstName, Department FROM Employees
ORDER BY PersonType, FirstName;
