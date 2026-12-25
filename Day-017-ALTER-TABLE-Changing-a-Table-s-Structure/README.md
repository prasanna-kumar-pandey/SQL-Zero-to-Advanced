# Day 017 · ALTER TABLE: Changing a Table's Structure

_Data Definition (DDL)_

## What ALTER can do
| Task | SQL Server |
|------|------------|
| add a column | `ALTER TABLE T ADD Phone VARCHAR(15) NULL;` |
| add several | `ALTER TABLE T ADD A INT, B DATE;` |
| change a type / size | `ALTER TABLE T ALTER COLUMN Phone VARCHAR(20);` |
| make NOT NULL | `ALTER TABLE T ALTER COLUMN Phone VARCHAR(20) NOT NULL;` (no NULLs may exist) |
| drop a column | `ALTER TABLE T DROP COLUMN Phone;` |
| add a constraint | `ALTER TABLE T ADD CONSTRAINT CK_T_Age CHECK (Age >= 18);` |
| drop a constraint | `ALTER TABLE T DROP CONSTRAINT CK_T_Age;` |
| rename a column | `EXEC sp_rename 'T.OldName', 'NewName', 'COLUMN';` |
| rename a table | `EXEC sp_rename 'OldTable', 'NewTable';` |

| | MySQL | PostgreSQL |
|--|-------|------------|
| change type | `ALTER TABLE T MODIFY Phone VARCHAR(20);` | `ALTER TABLE T ALTER COLUMN Phone TYPE VARCHAR(20);` |
| rename column | `ALTER TABLE T RENAME COLUMN a TO b;` | same |
| rename table | `RENAME TABLE a TO b;` | `ALTER TABLE a RENAME TO b;` |

New columns are added at the **end** and are NULL for existing rows (unless you give a DEFAULT).

## Examples

### Example 1: Add and drop columns  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Demo_Persons;
CREATE TABLE Demo_Persons (ID INT PRIMARY KEY, Name VARCHAR(50));
INSERT INTO Demo_Persons VALUES (1, 'Asha'), (2, 'Ravi');

ALTER TABLE Demo_Persons ADD Email VARCHAR(100);       -- NULL for existing rows
ALTER TABLE Demo_Persons ADD City VARCHAR(50);
SELECT * FROM Demo_Persons;

ALTER TABLE Demo_Persons DROP COLUMN City;
SELECT * FROM Demo_Persons;
DROP TABLE Demo_Persons;
```

### Example 2: Change a column's type and add a constraint  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] ALTER COLUMN and named CHECK constraint syntax
DROP TABLE IF EXISTS Demo_Meters;
CREATE TABLE Demo_Meters (MeterID INT PRIMARY KEY, Reading INT, Phase VARCHAR(5));
ALTER TABLE Demo_Meters ALTER COLUMN Reading DECIMAL(12, 2);                 -- allow decimals
ALTER TABLE Demo_Meters ADD CONSTRAINT CK_Meters_Phase CHECK (Phase IN ('1P', '3P'));
INSERT INTO Demo_Meters VALUES (1, 1534.75, '3P');
-- INSERT INTO Demo_Meters VALUES (2, 10, '2P');   -- fails the CHECK
ALTER TABLE Demo_Meters DROP CONSTRAINT CK_Meters_Phase;
DROP TABLE Demo_Meters;
```

### Example 3: Renaming with sp_rename  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
DROP TABLE IF EXISTS Demo_Old;
CREATE TABLE Demo_Old (ID INT, Nm VARCHAR(50));
EXEC sp_rename 'Demo_Old.Nm', 'Name', 'COLUMN';
EXEC sp_rename 'Demo_Old', 'Demo_New';
SELECT * FROM Demo_New;
DROP TABLE Demo_New;
```

## Practice

1. Add a `Phone` column to a copy of Customers and fill it for two customers.
2. Change `Phone` from VARCHAR(10) to VARCHAR(15).
3. Add a CHECK so Salary must be at least 20,000 on a copy of Employees.
4. Write question 2 for MySQL and PostgreSQL.

---

[⬅ Day 016](../Day-016-CREATE-TABLE-with-Constraints/README.md) · [🏠 Home](../README.md) · [Day 018 ➡](../Day-018-DROP-and-TRUNCATE-Removing-Tables-and-Data/README.md)
