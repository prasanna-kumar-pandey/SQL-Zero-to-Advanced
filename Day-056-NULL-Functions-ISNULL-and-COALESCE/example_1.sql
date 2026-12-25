-- Day 056 · NULL Functions: ISNULL and COALESCE — Default values for missing data
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    LastName,
    ISNULL(LastName, '-')            AS LastNameOrDash,
    COALESCE(Score, 0)               AS ScoreOrZero,
    COALESCE(Score, 0) + 50          AS BonusScore
FROM Customers;
