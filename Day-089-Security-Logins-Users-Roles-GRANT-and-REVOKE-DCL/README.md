# Day 089 · Security: Logins, Users, Roles, GRANT and REVOKE (DCL)

_Advanced SQL Techniques_

## Two levels in SQL Server
| Level | Object | Meaning |
|-------|--------|---------|
| Server | **Login** | who can connect to the server (Windows or SQL authentication) |
| Database | **User** | a login mapped into a database |
| Database | **Role** | a group of users with permissions (`db_datareader`, `db_datawriter`, `db_owner`, or your own) |

## DCL commands
```sql
GRANT SELECT, INSERT ON dbo.Orders TO analyst_role;
REVOKE INSERT ON dbo.Orders FROM analyst_role;
DENY DELETE ON dbo.Orders TO analyst_role;         -- DENY beats GRANT
GRANT EXECUTE ON dbo.PlaceOrder TO app_user;       -- run a procedure without table rights
GRANT SELECT ON SCHEMA::gold TO report_role;       -- a whole schema
```

## Good practice
- **Least privilege**: give only what is needed.
- Grant to **roles**, add users to roles.
- Apps get EXECUTE on procedures or SELECT on views, not full table access.
- Row-level security (`CREATE SECURITY POLICY`) and dynamic data masking (`MASKED WITH`) protect rows and sensitive columns.
- Never use the `sa` account for apps.

## Examples

### Example 1: Create a login, a user and a role  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: Testing permissions by impersonation  ([`example_2.sql`](example_2.sql))

```sql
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
```

### Example 3: Data masking and cleaning up  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
ALTER TABLE Customers ALTER COLUMN LastName ADD MASKED WITH (FUNCTION = 'partial(1,"xxxx",0)');
EXECUTE AS USER = 'report_user';
SELECT FirstName, LastName FROM dbo.Customers;    -- masked for this user (if granted SELECT)
REVERT;
ALTER TABLE Customers ALTER COLUMN LastName DROP MASKED;
DROP USER report_user;
DROP ROLE analyst_role;
DROP LOGIN report_login;
```

## Practice

1. Create a role that can read Orders and Products but not change them.
2. Give an app user EXECUTE on one procedure only.
3. What happens if a user is granted SELECT through one role and denied through another?
4. Why should applications not connect as `sa`?

---

[⬅ Day 088](../Day-088-User-Defined-Functions-PIVOT-and-Dynamic-SQL/README.md) · [🏠 Home](../README.md) · [Day 090 ➡](../Day-090-Indexes-Basics-Heap-Clustered-and-Non-Clustered/README.md)
