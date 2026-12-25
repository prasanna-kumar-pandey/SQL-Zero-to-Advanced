-- Day 100 · AI for Translating Between Databases and Generating Sample Data — Generating a large test table with SQL itself
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- 1,000 random-looking meter readings from a number sequence (no AI needed)
WITH n AS (
    SELECT 1 AS i
    UNION ALL
    SELECT i + 1 FROM n WHERE i < 1000
)
SELECT
    i                                    AS ReadingID,
    (i % 50) + 1                         AS MeterID,
    DATEADD(hour, i, CAST('2025-01-01' AS DATETIME2)) AS ReadingTime,
    ROUND(200 + (i * 37 % 61) / 2.0, 1)  AS Voltage
INTO Demo_Readings
FROM n
OPTION (MAXRECURSION 1000);
SELECT COUNT(*) AS Rows_, MIN(Voltage) AS MinV, MAX(Voltage) AS MaxV FROM Demo_Readings;
DROP TABLE Demo_Readings;
