-- Day 089 · Security: Logins, Users, Roles, GRANT and REVOKE (DCL) — Data masking and cleaning up
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
ALTER TABLE Customers ALTER COLUMN LastName ADD MASKED WITH (FUNCTION = 'partial(1,"xxxx",0)');
EXECUTE AS USER = 'report_user';
SELECT FirstName, LastName FROM dbo.Customers;    -- masked for this user (if granted SELECT)
REVERT;
ALTER TABLE Customers ALTER COLUMN LastName DROP MASKED;
DROP USER report_user;
DROP ROLE analyst_role;
DROP LOGIN report_login;
