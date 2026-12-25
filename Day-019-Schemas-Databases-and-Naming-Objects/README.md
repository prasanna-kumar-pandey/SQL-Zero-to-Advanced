# Day 019 · Schemas, Databases and Naming Objects

_Data Definition (DDL)_

## The object hierarchy
```
Server ─ Database (ShopDB) ─ Schema (dbo, Sales, HR) ─ Objects (tables, views, procedures, functions)
```
- A **schema** is a folder inside a database. The default schema is **dbo**.
- Full name of a table: `Database.Schema.Table`, e.g. `ShopDB.dbo.Customers`. Inside ShopDB you can write `dbo.Customers` or just `Customers`.
- Schemas help organise (e.g. `bronze`, `silver`, `gold` in a data warehouse) and control permissions per group of objects.

## Commands
| Task | SQL Server |
|------|------------|
| create / drop a database | `CREATE DATABASE SchoolDB;` / `DROP DATABASE SchoolDB;` |
| switch database | `USE SchoolDB;` |
| create a schema | `CREATE SCHEMA hr;` (must be the only statement in its batch) |
| create a table in it | `CREATE TABLE hr.Staff (...)` |
| move a table to another schema | `ALTER SCHEMA hr TRANSFER dbo.Staff;` |
| list schemas | `SELECT name FROM sys.schemas;` |

## Naming rules and conventions
- Letters, digits, `_`; start with a letter; avoid spaces and reserved words (`Order`, `User`, `Date`). If you must, wrap them: `[Order]`.
- Pick one style and stick to it: `PascalCase` (`OrderDate`, used here) or `snake_case` (`order_date`).
- Tables in plural or singular, but consistently. Prefix constraint names: `PK_`, `FK_`, `CK_`, `UQ_`, `DF_`.

## Examples

### Example 1: Create a schema and a table inside it  ([`example_1.sql`](example_1.sql))

```sql
-- [SQL Server only] (CREATE SCHEMA must be alone in its batch, hence GO)
CREATE SCHEMA hr;
GO
CREATE TABLE hr.Staff (StaffID INT PRIMARY KEY, Name VARCHAR(50));
INSERT INTO hr.Staff VALUES (1, 'Meera');
SELECT * FROM hr.Staff;
GO
DROP TABLE hr.Staff;
DROP SCHEMA hr;
```

### Example 2: Fully qualified names and the catalogue views  ([`example_2.sql`](example_2.sql))

```sql
SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_SCHEMA, TABLE_NAME;

-- These three mean the same table while connected to ShopDB:
-- SELECT * FROM ShopDB.dbo.Customers;   SELECT * FROM dbo.Customers;   SELECT * FROM Customers;
```

### Example 3: Create and remove a whole database  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
USE master;
GO
CREATE DATABASE SchoolDB;
GO
USE SchoolDB;
CREATE TABLE Students (StudentID INT PRIMARY KEY, Name VARCHAR(50));
GO
USE master;
DROP DATABASE SchoolDB;
GO
USE ShopDB;
```

## Practice

1. Create a schema `sales` and move a copy of Orders into it.
2. List all schemas of ShopDB with `sys.schemas`.
3. Why is `Order` a bad table name? How do you query it if it exists?
4. Design schemas for a college database (students, exams, hostel, accounts).

---

[⬅ Day 018](../Day-018-DROP-and-TRUNCATE-Removing-Tables-and-Data/README.md) · [🏠 Home](../README.md) · [Day 020 ➡](../Day-020-INSERT-Adding-Rows/README.md)
