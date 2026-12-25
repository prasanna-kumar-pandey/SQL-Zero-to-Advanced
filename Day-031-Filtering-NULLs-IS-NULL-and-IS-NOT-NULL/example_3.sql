-- Day 031 · Filtering NULLs: IS NULL and IS NOT NULL — How NULLs change counts and averages
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    COUNT(*)      AS AllCustomers,      -- 10
    COUNT(Score)  AS WithScore,         -- 8 (NULLs skipped)
    AVG(Score)    AS AvgOfKnownScores,  -- divides by 8
    SUM(Score) / COUNT(*) AS AvgTreatingNullAsZero
FROM Customers;
