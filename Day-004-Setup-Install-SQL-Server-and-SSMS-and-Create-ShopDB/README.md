# Day 004 · Setup: Install SQL Server and SSMS and Create ShopDB

_Introduction_

## What to install (all free)
| Tool | What it is |
|------|------------|
| **SQL Server 2022 Express** (or Developer edition) | the database engine that stores the data and runs queries |
| **SQL Server Management Studio (SSMS)** | the program where you write queries and see results (Windows) |
| **Azure Data Studio** / **VS Code + mssql extension** | lighter editors, also for Mac/Linux |

### Step by step (Windows)
1. Download **SQL Server Express** from Microsoft's SQL Server downloads page → choose **Basic** installation → accept → install. Note the instance name, usually `SQLEXPRESS`.
2. Download and install **SSMS**.
3. Open SSMS → *Connect to Server*:
   - Server type: Database Engine
   - Server name: `localhost\SQLEXPRESS` (or `.\SQLEXPRESS`)
   - Authentication: Windows Authentication
   - If you get a certificate error, tick **Trust server certificate**.
4. Click **Connect**. The **Object Explorer** on the left shows *Databases*, *Security*, …

### Create the practice database
1. In SSMS: **File → Open → File…** → choose `datasets/ShopDB_sqlserver.sql` from this course.
2. Press **Execute** (F5). The last query shows the row count of each table.
3. In Object Explorer right-click *Databases* → **Refresh** → you see **ShopDB** with 5 tables.
4. Before running any example: choose **ShopDB** in the database drop-down on the toolbar, or run `USE ShopDB;`.

### On Mac or Linux
Run SQL Server in **Docker** (`mcr.microsoft.com/mssql/server` image) and use Azure Data Studio or VS Code, or install **MySQL** / **PostgreSQL** and use `datasets/ShopDB_mysql.sql` / `ShopDB_postgresql.sql`.

## Working in SSMS
| Action | How |
|--------|-----|
| New query window | **New Query** (Ctrl+N) |
| Run everything | **Execute** (F5) |
| Run only some lines | select them, then F5 |
| Comment / uncomment | Ctrl+K Ctrl+C / Ctrl+K Ctrl+U |
| See table columns | expand ShopDB → Tables → dbo.Customers → Columns |
| Quick look at a table | right-click a table → *Select Top 1000 Rows* |
| IntelliSense refresh | Ctrl+Shift+R |

## Examples

### Example 1: Check that the setup worked  ([`example_1.sql`](example_1.sql))

```sql
USE ShopDB;

-- One row per table with its number of rows
SELECT 'Customers' AS TableName, COUNT(*) AS NumberOfRows FROM Customers
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrdersArchive', COUNT(*) FROM OrdersArchive;
```

### Example 2: List the tables and columns from the system catalogue  ([`example_2.sql`](example_2.sql))

```sql
-- INFORMATION_SCHEMA is a standard set of views describing the database
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_NAME;

SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Orders'
ORDER BY ORDINAL_POSITION;
```

### Example 3: Server and version information  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
SELECT @@VERSION AS VersionText;
SELECT DB_NAME() AS CurrentDatabase, SUSER_NAME() AS LoggedInAs, GETDATE() AS ServerTime;
EXEC sp_help 'Orders';       -- columns, types, keys and indexes of a table
```

## Practice

1. Install SQL Server Express and SSMS and connect to your server.
2. Run `ShopDB_sqlserver.sql`. How many rows does each table have?
3. Expand the Orders table in Object Explorer and list its columns and data types.
4. Run `ShopDB_sqlserver.sql` again. Why is it safe to do that? (Read its warning comment.)

---

[⬅ Day 003](../Day-003-SQL-Commands-DDL-DML-DQL-DCL-and-TCL/README.md) · [🏠 Home](../README.md) · [Day 005 ➡](../Day-005-The-ShopDB-Data-Model-and-Writing-Good-SQL/README.md)
