-- Day 017 · ALTER TABLE: Changing a Table's Structure — Renaming with sp_rename
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
DROP TABLE IF EXISTS Demo_Old;
CREATE TABLE Demo_Old (ID INT, Nm VARCHAR(50));
EXEC sp_rename 'Demo_Old.Nm', 'Name', 'COLUMN';
EXEC sp_rename 'Demo_Old', 'Demo_New';
SELECT * FROM Demo_New;
DROP TABLE Demo_New;
