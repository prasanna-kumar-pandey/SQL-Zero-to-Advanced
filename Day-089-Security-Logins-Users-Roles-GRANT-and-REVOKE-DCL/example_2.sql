-- Day 089 · Security: Logins, Users, Roles, GRANT and REVOKE (DCL) — Testing permissions by impersonation
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
EXECUTE AS USER = 'report_user';
SELECT TOP 3 OrderID, Sales FROM dbo.Orders;     -- allowed
BEGIN TRY
    SELECT TOP 1 * FROM dbo.Employees;           -- denied
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;
REVERT;                                           -- back to yourself
SELECT * FROM fn_my_permissions('dbo.Orders', 'OBJECT');
