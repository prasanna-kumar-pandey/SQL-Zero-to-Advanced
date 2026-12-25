-- Day 072 · Window Value Functions: LAG and LEAD — Electricity consumption from cumulative meter readings
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ReadingDate,
    MeterReading,
    MeterReading - LAG(MeterReading, 1, MeterReading) OVER (ORDER BY ReadingDate) AS UnitsUsed
FROM (VALUES ('2025-01-01', 10450), ('2025-02-01', 10712), ('2025-03-01', 10955),
             ('2025-04-01', 11290), ('2025-05-01', 11745)) AS m(ReadingDate, MeterReading);
