-- Day 017 · ALTER TABLE: Changing a Table's Structure — Change a column's type and add a constraint
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] ALTER COLUMN and named CHECK constraint syntax
DROP TABLE IF EXISTS Demo_Meters;
CREATE TABLE Demo_Meters (MeterID INT PRIMARY KEY, Reading INT, Phase VARCHAR(5));
ALTER TABLE Demo_Meters ALTER COLUMN Reading DECIMAL(12, 2);                 -- allow decimals
ALTER TABLE Demo_Meters ADD CONSTRAINT CK_Meters_Phase CHECK (Phase IN ('1P', '3P'));
INSERT INTO Demo_Meters VALUES (1, 1534.75, '3P');
-- INSERT INTO Demo_Meters VALUES (2, 10, '2P');   -- fails the CHECK
ALTER TABLE Demo_Meters DROP CONSTRAINT CK_Meters_Phase;
DROP TABLE Demo_Meters;
