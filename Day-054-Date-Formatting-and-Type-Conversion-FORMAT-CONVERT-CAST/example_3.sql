-- Day 054 · Date Formatting and Type Conversion: FORMAT, CONVERT, CAST — TRY_CAST for messy text
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    RawValue,
    TRY_CAST(RawValue AS INT)    AS AsInteger,
    TRY_CAST(RawValue AS DATE)   AS AsDate
FROM (VALUES ('42'), ('4.2'), ('abc'), ('2025-02-30'), ('2025-02-28')) AS t(RawValue);
