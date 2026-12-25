-- Day 057 · NULLIF: Turning Values into NULL — Safe division
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    Revenue, Units,
    Revenue / NULLIF(Units, 0)       AS RevenuePerUnit       -- NULL instead of an error
FROM (VALUES (1000, 4), (500, 0), (900, 3)) AS t(Revenue, Units);
