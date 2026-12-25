-- Day 017 · ALTER TABLE: Changing a Table's Structure — Add and drop columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Persons;
CREATE TABLE Demo_Persons (ID INT PRIMARY KEY, Name VARCHAR(50));
INSERT INTO Demo_Persons VALUES (1, 'Asha'), (2, 'Ravi');

ALTER TABLE Demo_Persons ADD Email VARCHAR(100);       -- NULL for existing rows
ALTER TABLE Demo_Persons ADD City VARCHAR(50);
SELECT * FROM Demo_Persons;

ALTER TABLE Demo_Persons DROP COLUMN City;
SELECT * FROM Demo_Persons;
DROP TABLE Demo_Persons;
