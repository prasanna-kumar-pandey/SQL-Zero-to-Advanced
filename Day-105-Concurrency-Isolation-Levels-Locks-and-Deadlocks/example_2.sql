-- Day 105 · Concurrency: Isolation Levels, Locks and Deadlocks — A dirty read and blocking with two query windows
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
