# Day 018 · DROP and TRUNCATE: Removing Tables and Data

_Data Definition (DDL)_

## Three ways to "remove"
| Command | Removes | Structure stays? | WHERE? | Speed | Undo |
|---------|---------|------------------|--------|-------|------|
| `DELETE FROM T WHERE ...` | chosen rows (or all) | yes | yes | slow on big tables (logs each row) | inside a transaction, yes |
| `TRUNCATE TABLE T` | **all** rows | yes | no | very fast | inside a transaction in SQL Server, yes |
| `DROP TABLE T` | the **whole table** | no | no | fast | no (restore from backup) |

- `TRUNCATE` also **resets IDENTITY** to its seed; `DELETE` does not.
- `TRUNCATE` is not allowed on a table referenced by a foreign key.
- `DROP TABLE IF EXISTS T` (SQL Server 2016+) does not fail when the table is missing.
- Other objects are dropped the same way: `DROP VIEW`, `DROP INDEX`, `DROP PROCEDURE`, `DROP DATABASE`.

> ⚠️ There is no recycle bin. Before DROP or TRUNCATE in real systems: check the database you are connected to, and have a backup.

## Examples

### Example 1: DELETE vs TRUNCATE vs DROP  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Demo_Logs;
CREATE TABLE Demo_Logs (ID INT, Msg VARCHAR(50));
INSERT INTO Demo_Logs VALUES (1, 'start'), (2, 'run'), (3, 'stop');

DELETE FROM Demo_Logs WHERE ID = 2;       -- one row gone
SELECT * FROM Demo_Logs;

TRUNCATE TABLE Demo_Logs;                 -- all rows gone, table still exists
SELECT COUNT(*) AS RowsLeft FROM Demo_Logs;

DROP TABLE Demo_Logs;                     -- the table itself is gone
```

### Example 2: DROP TABLE IF EXISTS makes scripts re-runnable  ([`example_2.sql`](example_2.sql))

```sql
DROP TABLE IF EXISTS Demo_Report;         -- no error even the first time
CREATE TABLE Demo_Report (Country VARCHAR(50), Customers INT);
INSERT INTO Demo_Report
SELECT Country, COUNT(*) FROM Customers GROUP BY Country;
SELECT * FROM Demo_Report;
DROP TABLE IF EXISTS Demo_Report;
```

### Example 3: TRUNCATE resets IDENTITY, DELETE does not  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
DROP TABLE IF EXISTS Demo_Seq;
CREATE TABLE Demo_Seq (ID INT IDENTITY(1,1), V VARCHAR(5));
INSERT INTO Demo_Seq (V) VALUES ('a'), ('b');
DELETE FROM Demo_Seq;
INSERT INTO Demo_Seq (V) VALUES ('c');
SELECT * FROM Demo_Seq;          -- ID = 3
TRUNCATE TABLE Demo_Seq;
INSERT INTO Demo_Seq (V) VALUES ('d');
SELECT * FROM Demo_Seq;          -- ID = 1 again
DROP TABLE Demo_Seq;
```

## Practice

1. Which command would you use to empty a 10-million-row staging table every night? Why?
2. Which command removes only last year's rows?
3. What happens to a view that uses a table you drop?
4. Write a re-runnable script that creates and fills a table of products under Rs 5,000.

---

[⬅ Day 017](../Day-017-ALTER-TABLE-Changing-a-Table-s-Structure/README.md) · [🏠 Home](../README.md) · [Day 019 ➡](../Day-019-Schemas-Databases-and-Naming-Objects/README.md)
