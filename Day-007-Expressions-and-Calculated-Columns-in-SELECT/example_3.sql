-- Day 007 · Expressions and Calculated Columns in SELECT — NULL spreads through calculations
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    Score,
    Score + 100        AS ScorePlus100,       -- NULL stays NULL
    Score * 2          AS DoubleScore
FROM Customers;
