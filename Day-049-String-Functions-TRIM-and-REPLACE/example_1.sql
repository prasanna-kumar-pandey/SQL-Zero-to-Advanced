-- Day 049 · String Functions: TRIM and REPLACE — Cleaning spaces
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    CONCAT('|', '  Kurukshetra  ', '|')          AS Original,
    CONCAT('|', TRIM('  Kurukshetra  '), '|')    AS Trimmed,
    CONCAT('|', LTRIM('  Kurukshetra  '), '|')   AS LeftTrimmed,
    CONCAT('|', RTRIM('  Kurukshetra  '), '|')   AS RightTrimmed;
