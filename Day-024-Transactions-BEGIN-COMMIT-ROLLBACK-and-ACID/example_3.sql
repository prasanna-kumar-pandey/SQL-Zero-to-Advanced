-- Day 024 · Transactions: BEGIN, COMMIT, ROLLBACK and ACID — Automatic rollback on error with TRY/CATCH
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
DROP TABLE IF EXISTS Demo_Accounts;
CREATE TABLE Demo_Accounts (AccountID INT PRIMARY KEY, Balance INT CHECK (Balance >= 0));
INSERT INTO Demo_Accounts VALUES (1, 5000), (2, 1000);

BEGIN TRY
    BEGIN TRANSACTION;
        UPDATE Demo_Accounts SET Balance = Balance + 8000 WHERE AccountID = 2;
        UPDATE Demo_Accounts SET Balance = Balance - 8000 WHERE AccountID = 1;   -- breaks the CHECK
    COMMIT;
END TRY
BEGIN CATCH
    ROLLBACK;
    PRINT 'Transfer failed: ' + ERROR_MESSAGE();
END CATCH;

SELECT * FROM Demo_Accounts;      -- unchanged: 5000 and 1000
DROP TABLE Demo_Accounts;
