-- Day 022 · UPDATE: Changing Existing Rows — Update many rows with an expression
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- 10% raise for the Sales department
SELECT FirstName, Salary FROM Employees WHERE Department = 'Sales';

UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'Sales';

SELECT FirstName, Salary FROM Employees WHERE Department = 'Sales';
-- Replace NULL scores by 0
UPDATE Customers SET Score = 0 WHERE Score IS NULL;
SELECT FirstName, Score FROM Customers;
