-- Day 018 · DROP and TRUNCATE: Removing Tables and Data — DROP TABLE IF EXISTS makes scripts re-runnable
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Report;         -- no error even the first time
CREATE TABLE Demo_Report (Country VARCHAR(50), Customers INT);
INSERT INTO Demo_Report
SELECT Country, COUNT(*) FROM Customers GROUP BY Country;
SELECT * FROM Demo_Report;
DROP TABLE IF EXISTS Demo_Report;
