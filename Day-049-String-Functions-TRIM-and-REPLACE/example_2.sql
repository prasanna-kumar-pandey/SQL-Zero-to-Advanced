-- Day 049 · String Functions: TRIM and REPLACE — Finding values with extra spaces
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Raw;
CREATE TABLE Demo_Raw (ID INT, City VARCHAR(50));
INSERT INTO Demo_Raw VALUES (1, 'Delhi'), (2, ' Pune'), (3, 'Mumbai  '), (4, ' Satna ');
SELECT ID, CONCAT('[', City, ']') AS Shown, CONCAT('[', TRIM(City), ']') AS Cleaned
FROM Demo_Raw
WHERE City <> TRIM(City) OR City LIKE ' %';
UPDATE Demo_Raw SET City = TRIM(City);
SELECT ID, CONCAT('[', City, ']') AS City FROM Demo_Raw;
DROP TABLE Demo_Raw;
