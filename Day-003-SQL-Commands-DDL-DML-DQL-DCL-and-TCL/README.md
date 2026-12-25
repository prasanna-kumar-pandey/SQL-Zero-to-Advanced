# Day 003 · SQL Commands: DDL, DML, DQL, DCL and TCL

_Introduction_

## The five groups of SQL commands
| Group | Full name | Purpose | Commands |
|-------|-----------|---------|----------|
| **DDL** | Data Definition Language | define the **structure** | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| **DML** | Data Manipulation Language | change the **data** | `INSERT`, `UPDATE`, `DELETE`, `MERGE` |
| **DQL** | Data Query Language | **read** data | `SELECT` |
| **DCL** | Data Control Language | **permissions** | `GRANT`, `REVOKE`, `DENY` |
| **TCL** | Transaction Control Language | group changes safely | `BEGIN TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVE TRANSACTION` |

(Some books put `SELECT` inside DML. The idea is the same.)

## How this course follows them
- **DQL (SELECT)** first, because reading data is what you will do most: Days 6–14.
- **DDL**: Days 15–19. **DML** and **TCL**: Days 20–25.
- **DCL**: Day 89.

## A day in the life of a table
```
CREATE TABLE   -> the table exists, empty           (DDL)
INSERT         -> rows are added                    (DML)
SELECT         -> rows are read                     (DQL)
UPDATE/DELETE  -> rows are changed/removed          (DML)
ALTER TABLE    -> a column is added                 (DDL)
DROP TABLE     -> the table is gone                 (DDL)
```

## Examples

### Example 1: DDL and DML on a small table  ([`example_1.sql`](example_1.sql))

```sql
-- DDL: create a table
CREATE TABLE Demo_Students (
    StudentID INT PRIMARY KEY,
    Name      VARCHAR(50),
    Marks     INT
);
-- DML: add rows
INSERT INTO Demo_Students (StudentID, Name, Marks) VALUES (1, 'Asha', 88), (2, 'Ravi', 72);
-- DQL: read them
SELECT * FROM Demo_Students;
-- DML: change and delete
UPDATE Demo_Students SET Marks = 75 WHERE StudentID = 2;
DELETE FROM Demo_Students WHERE StudentID = 1;
SELECT * FROM Demo_Students;
-- DDL: remove the table
DROP TABLE Demo_Students;
```

### Example 2: TCL: undo changes with a transaction  ([`example_2.sql`](example_2.sql))

```sql
CREATE TABLE Demo_Wallet (Owner VARCHAR(20), Balance INT);
INSERT INTO Demo_Wallet VALUES ('Asha', 1000);

BEGIN TRANSACTION;
    UPDATE Demo_Wallet SET Balance = Balance - 5000 WHERE Owner = 'Asha';
    SELECT * FROM Demo_Wallet;          -- shows -4000 inside the transaction
ROLLBACK;                               -- undo: the money is back

SELECT * FROM Demo_Wallet;              -- 1000 again
DROP TABLE Demo_Wallet;
```

### Example 3: DCL: giving and taking permissions  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] (needs a login called report_user; covered on Day 89)
GRANT SELECT ON Customers TO report_user;     -- may read the table
REVOKE SELECT ON Customers FROM report_user;  -- permission taken back
DENY DELETE ON Orders TO report_user;         -- explicitly forbidden
```

## Practice

1. Put each command in its group: `SELECT`, `ALTER`, `COMMIT`, `GRANT`, `UPDATE`, `TRUNCATE`, `MERGE`.
2. Which group would a data analyst use the most? Which one a database administrator?
3. What would happen in example 2 if `COMMIT` were used instead of `ROLLBACK`?
4. Write the four statements to create a table `Demo_City(Name, State)`, add 2 rows, read them and drop the table.

---

[⬅ Day 002](../Day-002-What-is-a-Database-Types-Tables-Rows-Columns-and-Keys/README.md) · [🏠 Home](../README.md) · [Day 004 ➡](../Day-004-Setup-Install-SQL-Server-and-SSMS-and-Create-ShopDB/README.md)
