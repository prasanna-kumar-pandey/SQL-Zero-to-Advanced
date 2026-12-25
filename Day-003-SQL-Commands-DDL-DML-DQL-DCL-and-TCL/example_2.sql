-- Day 003 · SQL Commands: DDL, DML, DQL, DCL and TCL — TCL: undo changes with a transaction
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

CREATE TABLE Demo_Wallet (Owner VARCHAR(20), Balance INT);
INSERT INTO Demo_Wallet VALUES ('Asha', 1000);

BEGIN TRANSACTION;
    UPDATE Demo_Wallet SET Balance = Balance - 5000 WHERE Owner = 'Asha';
    SELECT * FROM Demo_Wallet;          -- shows -4000 inside the transaction
ROLLBACK;                               -- undo: the money is back

SELECT * FROM Demo_Wallet;              -- 1000 again
DROP TABLE Demo_Wallet;
