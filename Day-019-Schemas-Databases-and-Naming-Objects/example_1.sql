-- Day 019 · Schemas, Databases and Naming Objects — Create a schema and a table inside it
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] (CREATE SCHEMA must be alone in its batch, hence GO)
CREATE SCHEMA hr;
GO
CREATE TABLE hr.Staff (StaffID INT PRIMARY KEY, Name VARCHAR(50));
INSERT INTO hr.Staff VALUES (1, 'Meera');
SELECT * FROM hr.Staff;
GO
DROP TABLE hr.Staff;
DROP SCHEMA hr;
