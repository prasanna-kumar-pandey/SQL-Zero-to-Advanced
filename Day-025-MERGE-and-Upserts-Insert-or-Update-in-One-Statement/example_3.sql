-- Day 025 · MERGE and Upserts: Insert or Update in One Statement — MERGE with delete and OUTPUT
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] WHEN NOT MATCHED BY SOURCE and OUTPUT
DROP TABLE IF EXISTS Demo_Stock;
DROP TABLE IF EXISTS Demo_StockFeed;
CREATE TABLE Demo_Stock (ItemID INT PRIMARY KEY, Qty INT);
CREATE TABLE Demo_StockFeed (ItemID INT PRIMARY KEY, Qty INT);
INSERT INTO Demo_Stock VALUES (1, 10), (2, 5), (3, 7);
INSERT INTO Demo_StockFeed VALUES (1, 12), (4, 20);

MERGE INTO Demo_Stock AS t
USING Demo_StockFeed AS s ON t.ItemID = s.ItemID
WHEN MATCHED THEN UPDATE SET t.Qty = s.Qty
WHEN NOT MATCHED BY TARGET THEN INSERT (ItemID, Qty) VALUES (s.ItemID, s.Qty)
WHEN NOT MATCHED BY SOURCE THEN DELETE
OUTPUT $action AS Action, inserted.ItemID AS NewID, deleted.ItemID AS OldID;

SELECT * FROM Demo_Stock;
DROP TABLE Demo_Stock;
DROP TABLE Demo_StockFeed;
