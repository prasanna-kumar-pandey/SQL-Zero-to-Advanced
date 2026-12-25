-- Day 041 · SELF JOIN: A Table Joined to Itself — Employees who earn more than their manager
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT e.FirstName AS Employee, e.Salary, m.FirstName AS Manager, m.Salary AS ManagerSalary
FROM Employees AS e
JOIN Employees AS m ON e.ManagerID = m.EmployeeID
WHERE e.Salary > m.Salary * 0.8;          -- within 20% of the manager's salary
