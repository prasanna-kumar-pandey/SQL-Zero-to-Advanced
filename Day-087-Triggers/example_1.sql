-- Day 087 · Triggers — An audit log of new employees
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
DROP TABLE IF EXISTS EmployeeLog;
CREATE TABLE EmployeeLog (
    LogID      INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    Action     VARCHAR(20),
    Details    VARCHAR(200),
    LoggedAt   DATETIME2 DEFAULT SYSDATETIME()
);
GO
CREATE OR ALTER TRIGGER trg_Employees_Insert ON Employees
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO EmployeeLog (EmployeeID, Action, Details)
    SELECT EmployeeID, 'INSERT', CONCAT('New employee ', FirstName, ' in ', Department)
    FROM inserted;                          -- works for one or many rows
END;
GO
INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, Salary, ManagerID)
VALUES (9, 'Rohan', 'Saxena', 'IT', 64000, 5), (10, 'Tara', 'Bose', 'HR', 57000, 8);
SELECT * FROM EmployeeLog;
