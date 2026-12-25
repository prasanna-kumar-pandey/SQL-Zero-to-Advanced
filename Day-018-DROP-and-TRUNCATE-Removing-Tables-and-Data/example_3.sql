-- Day 018 · DROP and TRUNCATE: Removing Tables and Data — TRUNCATE resets IDENTITY, DELETE does not
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
DROP TABLE IF EXISTS Demo_Seq;
CREATE TABLE Demo_Seq (ID INT IDENTITY(1,1), V VARCHAR(5));
INSERT INTO Demo_Seq (V) VALUES ('a'), ('b');
DELETE FROM Demo_Seq;
INSERT INTO Demo_Seq (V) VALUES ('c');
SELECT * FROM Demo_Seq;          -- ID = 3
TRUNCATE TABLE Demo_Seq;
INSERT INTO Demo_Seq (V) VALUES ('d');
SELECT * FROM Demo_Seq;          -- ID = 1 again
DROP TABLE Demo_Seq;
