-- Day 024 · Transactions: BEGIN, COMMIT, ROLLBACK and ACID — ROLLBACK undoes a mistake
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Accounts;
CREATE TABLE Demo_Accounts (AccountID INT PRIMARY KEY, Owner VARCHAR(20), Balance INT);
INSERT INTO Demo_Accounts VALUES (1, 'Asha', 5000), (2, 'Ravi', 1000);

BEGIN TRANSACTION;
    UPDATE Demo_Accounts SET Balance = 0;     -- oops: forgot WHERE!
    SELECT * FROM Demo_Accounts;              -- everything is 0
ROLLBACK;

SELECT * FROM Demo_Accounts;                  -- saved: 5000 and 1000
DROP TABLE Demo_Accounts;
