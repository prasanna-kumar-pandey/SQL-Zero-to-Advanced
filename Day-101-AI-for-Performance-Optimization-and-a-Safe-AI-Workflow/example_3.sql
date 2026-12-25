-- Day 101 · AI for Performance Optimization and a Safe AI Workflow — Testing an AI-generated UPDATE inside a transaction
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- AI suggestion: "give a 5% raise to employees earning below their department average"
BEGIN TRANSACTION;
    UPDATE Employees
    SET Salary = Salary * 1.05
    WHERE Salary < (SELECT AVG(x.Salary) FROM Employees AS x WHERE x.Department = Employees.Department);
    SELECT FirstName, Department, Salary FROM Employees ORDER BY Department;   -- inspect
ROLLBACK;   -- undo while testing; use COMMIT only when the result is right
