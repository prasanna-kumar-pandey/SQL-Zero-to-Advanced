-- Day 015 · Data Types in SQL Server — Exact DECIMAL vs approximate FLOAT
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CAST(0.1 AS DECIMAL(10,2)) + CAST(0.2 AS DECIMAL(10,2)) AS DecimalSum,   -- exactly 0.30
    CAST(0.1 AS FLOAT) + CAST(0.2 AS FLOAT)                 AS FloatSum;     -- 0.30000000000000004
