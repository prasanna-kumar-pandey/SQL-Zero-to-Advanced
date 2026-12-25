-- Day 087 · Triggers — Logging salary changes with old and new values
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
DROP TABLE IF EXISTS SalaryHistory;
CREATE TABLE SalaryHistory (EmployeeID INT, OldSalary INT, NewSalary INT, ChangedAt DATETIME2 DEFAULT SYSDATETIME());
GO
CREATE OR ALTER TRIGGER trg_Employees_Salary ON Employees
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF UPDATE(Salary)
        INSERT INTO SalaryHistory (EmployeeID, OldSalary, NewSalary)
        SELECT d.EmployeeID, d.Salary, i.Salary
        FROM deleted AS d
        JOIN inserted AS i ON d.EmployeeID = i.EmployeeID
        WHERE ISNULL(d.Salary, -1) <> ISNULL(i.Salary, -1);
END;
GO
UPDATE Employees SET Salary = Salary * 1.05 WHERE Department = 'IT';
SELECT * FROM SalaryHistory;
