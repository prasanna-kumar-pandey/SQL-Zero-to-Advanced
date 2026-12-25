-- Day 021 · INSERT ... SELECT and SELECT INTO: Copying Data — SELECT INTO: create a backup table instantly
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT *
INTO Demo_Orders_Backup
FROM Orders;

SELECT COUNT(*) AS BackedUpRows FROM Demo_Orders_Backup;
DROP TABLE Demo_Orders_Backup;
