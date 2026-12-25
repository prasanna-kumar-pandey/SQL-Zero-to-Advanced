-- Day 105 · Concurrency: Isolation Levels, Locks and Deadlocks — Setting isolation levels and seeing locks
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
