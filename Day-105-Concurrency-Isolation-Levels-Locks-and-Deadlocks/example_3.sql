-- Day 105 · Concurrency: Isolation Levels, Locks and Deadlocks — Producing a deadlock and handling it with a retry
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
