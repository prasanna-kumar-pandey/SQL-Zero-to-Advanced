-- Day 024 · Transactions: BEGIN, COMMIT, ROLLBACK and ACID — A money transfer that commits
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Accounts;
CREATE TABLE Demo_Accounts (AccountID INT PRIMARY KEY, Owner VARCHAR(20), Balance INT CHECK (Balance >= 0));
INSERT INTO Demo_Accounts VALUES (1, 'Asha', 5000), (2, 'Ravi', 1000);

BEGIN TRANSACTION;
    UPDATE Demo_Accounts SET Balance = Balance - 1500 WHERE AccountID = 1;
    UPDATE Demo_Accounts SET Balance = Balance + 1500 WHERE AccountID = 2;
COMMIT;

SELECT * FROM Demo_Accounts;              -- 3500 and 2500
DROP TABLE Demo_Accounts;
