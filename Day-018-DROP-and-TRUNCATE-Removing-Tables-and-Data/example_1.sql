-- Day 018 · DROP and TRUNCATE: Removing Tables and Data — DELETE vs TRUNCATE vs DROP
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Logs;
CREATE TABLE Demo_Logs (ID INT, Msg VARCHAR(50));
INSERT INTO Demo_Logs VALUES (1, 'start'), (2, 'run'), (3, 'stop');

DELETE FROM Demo_Logs WHERE ID = 2;       -- one row gone
SELECT * FROM Demo_Logs;

TRUNCATE TABLE Demo_Logs;                 -- all rows gone, table still exists
SELECT COUNT(*) AS RowsLeft FROM Demo_Logs;

DROP TABLE Demo_Logs;                     -- the table itself is gone
