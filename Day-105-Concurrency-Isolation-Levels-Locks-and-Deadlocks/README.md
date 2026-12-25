# Day 105 · Concurrency: Isolation Levels, Locks and Deadlocks

_Beyond the Basics_

## Many users at the same time
A database serves many sessions at once. Without control, they can see each other's half-finished work. The **I** in ACID (isolation) is controlled with **locks** and **isolation levels**.

## Read problems
| Problem | What happens |
|---------|--------------|
| **Dirty read** | you read data another transaction changed but has **not committed** (it may roll back) |
| **Non-repeatable read** | you read a row twice in one transaction and get **different values** |
| **Phantom read** | you run the same query twice and **new rows** appear |
| **Lost update** | two sessions read the same value, both write, one change is lost |

## Isolation levels in SQL Server
| Level | Dirty | Non-repeatable | Phantom | Notes |
|-------|-------|----------------|---------|-------|
| READ UNCOMMITTED (`NOLOCK`) | possible | possible | possible | fastest, can return wrong data |
| **READ COMMITTED** (default) | no | possible | possible | shared locks released after each read |
| REPEATABLE READ | no | no | possible | keeps shared locks until the end |
| SERIALIZABLE | no | no | no | range locks, least concurrency |
| SNAPSHOT | no | no | no | row versions in tempdb, readers don't block writers |

`READ_COMMITTED_SNAPSHOT ON` (a database option, default in Azure SQL) makes the default level use row versions, so readers and writers stop blocking each other.

## Locks
- **Shared (S)** for reading, **Exclusive (X)** for writing, **Update (U)** while finding rows to update, **Intent** locks on higher levels.
- Granularity: row → page → table (SQL Server may **escalate** many row locks into a table lock).
- **Blocking**: a session waits for a lock held by another. Normal, as long as it is short.

## Deadlocks
Session A locks row 1 and wants row 2; session B locks row 2 and wants row 1. Neither can continue. SQL Server detects it, **kills one transaction (the deadlock victim, error 1205)** and lets the other finish.

How to avoid them:
1. Access tables and rows **in the same order** everywhere.
2. Keep transactions **short**; no user input inside a transaction.
3. Use good **indexes** so fewer rows are locked.
4. Use snapshot-based isolation for reports.
5. **Retry** the victim transaction in code.

## Other databases
PostgreSQL and Oracle use row versions (MVCC) by default, so readers never block writers. MySQL InnoDB's default is REPEATABLE READ.

## Examples

### Example 1: Setting isolation levels and seeing locks  ([`example_1.sql`](example_1.sql))

```sql
-- [SQL Server only]
USE ShopDB;
GO
-- See the current level of your session
SELECT CASE transaction_isolation_level
         WHEN 1 THEN 'READ UNCOMMITTED' WHEN 2 THEN 'READ COMMITTED'
         WHEN 3 THEN 'REPEATABLE READ'  WHEN 4 THEN 'SERIALIZABLE' WHEN 5 THEN 'SNAPSHOT' END AS IsolationLevel
FROM sys.dm_exec_sessions
WHERE session_id = @@SPID;
GO
-- Hold locks inside a transaction and look at them
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
BEGIN TRANSACTION;
    SELECT * FROM Customers WHERE CustomerID = 1;          -- S lock kept until COMMIT
    UPDATE Products SET Price = Price WHERE ProductID = 101; -- X lock

    SELECT resource_type, request_mode, request_status, resource_description
    FROM sys.dm_tran_locks
    WHERE request_session_id = @@SPID;
COMMIT;
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;           -- back to the default
```

### Example 2: A dirty read and blocking with two query windows  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
-- Open TWO query windows in SSMS on ShopDB and run the parts in the order shown.

-- ===== Window 1 =====
BEGIN TRANSACTION;
    UPDATE Customers SET Score = 999 WHERE CustomerID = 1;   -- not committed yet
-- (leave it open, go to window 2)

-- ===== Window 2 =====
SELECT Score FROM Customers WHERE CustomerID = 1;
-- waits (blocked) because READ COMMITTED does not read uncommitted rows

SELECT Score FROM Customers WITH (NOLOCK) WHERE CustomerID = 1;
-- returns 999 at once: a DIRTY READ

-- Find who is blocking whom (run in a third window)
SELECT session_id, blocking_session_id, wait_type, wait_time
FROM sys.dm_exec_requests
WHERE blocking_session_id <> 0;

-- ===== Window 1 =====
ROLLBACK;     -- the 999 never really existed; window 2's NOLOCK read was wrong
```

### Example 3: Producing a deadlock and handling it with a retry  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
-- Window 1                                   -- Window 2
-- BEGIN TRAN;                                -- BEGIN TRAN;
-- UPDATE Products SET Price = Price          -- UPDATE Customers SET Score = Score
--   WHERE ProductID = 101;                   --   WHERE CustomerID = 1;
-- UPDATE Customers SET Score = Score         -- UPDATE Products SET Price = Price
--   WHERE CustomerID = 1;    -- waits...     --   WHERE ProductID = 101;  -- DEADLOCK
-- One window gets error 1205 and is rolled back. Fix: update the tables in the SAME order.

-- Retry pattern for the victim
DECLARE @tries INT = 1;
WHILE @tries <= 3
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION;
            UPDATE Products  SET Price = Price WHERE ProductID = 101;   -- always Products first
            UPDATE Customers SET Score = Score WHERE CustomerID = 1;    -- then Customers
        COMMIT;
        BREAK;                                         -- success
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        IF ERROR_NUMBER() = 1205 AND @tries < 3
        BEGIN
            SET @tries += 1;
            WAITFOR DELAY '00:00:00.200';              -- short pause, then retry
        END
        ELSE
            THROW;
    END CATCH
END;
```

## Practice

1. In two windows, show a non-repeatable read under READ COMMITTED, then show that REPEATABLE READ prevents it.
2. Turn on `ALLOW_SNAPSHOT_ISOLATION` for ShopDB and repeat the blocking example with `SET TRANSACTION ISOLATION LEVEL SNAPSHOT`.
3. Explain why `WITH (NOLOCK)` in a banking report is dangerous.
4. Write the bank transfer of Project 6 so that it takes locks on the two accounts in account-number order.
5. Interview question: what is the difference between blocking and a deadlock?

---

[⬅ Day 104](../Day-104-Database-Design-Keys-ER-Diagrams-and-Normalization-1NF-2NF-3NF/README.md) · [🏠 Home](../README.md) · [Day 106 ➡](../Day-106-JSON-in-SQL-Reading-Querying-and-Producing-JSON/README.md)
