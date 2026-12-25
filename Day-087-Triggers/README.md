# Day 087 · Triggers

_Advanced SQL Techniques_

## What is a trigger?
A **trigger** is a special procedure that runs **automatically** when something happens to a table:
| Type | Fires on |
|------|----------|
| **DML trigger** `AFTER INSERT/UPDATE/DELETE` | after the change succeeded |
| **INSTEAD OF trigger** | instead of the change (often on views) |
| **DDL trigger** | `CREATE/ALTER/DROP` of objects |
| **LOGON trigger** | user logins |

## The inserted and deleted tables
Inside a DML trigger SQL Server provides two virtual tables:
- `inserted`: the new rows (INSERT, and new values of UPDATE)
- `deleted`: the old rows (DELETE, and old values of UPDATE)
A trigger fires **once per statement**, not per row, so always write it for **many rows** (join to `inserted`, don't assume one value).

## Uses
- **Audit logs** (who changed what, when) – the most common
- enforcing complex rules a CHECK can't express
- keeping derived data in sync (stock levels)

## Cautions
Triggers are invisible to the person running the INSERT: they can surprise people and slow down writes. Keep them small; prefer constraints and procedures where possible.

MySQL: `CREATE TRIGGER t AFTER INSERT ON T FOR EACH ROW ...` (row-level, `NEW`/`OLD`). PostgreSQL: a trigger function + `CREATE TRIGGER`.

## Examples

### Example 1: An audit log of new employees  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: Logging salary changes with old and new values  ([`example_2.sql`](example_2.sql))

```sql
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
```

### Example 3: Blocking a change with a trigger, and removing triggers  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER TRIGGER trg_Orders_NoDeleteDelivered ON Orders
AFTER DELETE
AS
BEGIN
    IF EXISTS (SELECT 1 FROM deleted WHERE OrderStatus = 'Delivered')
    BEGIN
        ROLLBACK;
        THROW 50010, 'Delivered orders cannot be deleted', 1;
    END
END;
GO
BEGIN TRY
    DELETE FROM Orders WHERE OrderID = 1001;      -- delivered: blocked
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;
GO
SELECT name, OBJECT_NAME(parent_id) AS OnTable FROM sys.triggers;
DROP TRIGGER IF EXISTS trg_Orders_NoDeleteDelivered;
DROP TRIGGER IF EXISTS trg_Employees_Insert;
DROP TRIGGER IF EXISTS trg_Employees_Salary;
```

## Practice

1. Create an audit trigger for deleted customers.
2. Write a trigger that refuses products with a price above 10 lakh.
3. Why must a trigger handle many rows at once?
4. Write the audit trigger of example 1 for MySQL (`FOR EACH ROW`, `NEW`).

---

[⬅ Day 086](../Day-086-Stored-Procedures-Parameters-Variables-Control-Flow-and-Error-Handling/README.md) · [🏠 Home](../README.md) · [Day 088 ➡](../Day-088-User-Defined-Functions-PIVOT-and-Dynamic-SQL/README.md)
