-- Day 089 · Security: Logins, Users, Roles, GRANT and REVOKE (DCL) — Create a login, a user and a role
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] run as an administrator
CREATE LOGIN report_login WITH PASSWORD = 'Str0ng!Passw0rd#2025';
GO
USE ShopDB;
CREATE USER report_user FOR LOGIN report_login;
CREATE ROLE analyst_role;
ALTER ROLE analyst_role ADD MEMBER report_user;
GRANT SELECT ON dbo.Orders TO analyst_role;
GRANT SELECT ON dbo.Products TO analyst_role;
DENY SELECT ON dbo.Employees TO analyst_role;    -- salaries stay private
