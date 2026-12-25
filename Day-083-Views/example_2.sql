-- Day 083 · Views — A view for security: no salaries, only one department
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP VIEW IF EXISTS vw_SalesTeam;
GO
CREATE VIEW vw_SalesTeam AS
SELECT EmployeeID, FirstName, LastName, Department      -- Salary and BirthDate are hidden
FROM Employees
WHERE Department = 'Sales';                             -- only Sales rows
GO
SELECT * FROM vw_SalesTeam;
DROP VIEW vw_SalesTeam;
