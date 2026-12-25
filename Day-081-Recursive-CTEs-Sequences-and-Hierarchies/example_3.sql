-- Day 081 · Recursive CTEs: Sequences and Hierarchies — Filling missing days with zero sales
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH Days AS (
    SELECT CAST('2025-01-01' AS DATE) AS d
    UNION ALL
    SELECT DATEADD(day, 1, d) FROM Days WHERE d < '2025-01-31'
)
SELECT d.d AS SalesDate, COALESCE(SUM(o.Sales), 0) AS Sales
FROM Days AS d
LEFT JOIN Orders AS o ON o.OrderDate = d.d
GROUP BY d.d
ORDER BY d.d;
