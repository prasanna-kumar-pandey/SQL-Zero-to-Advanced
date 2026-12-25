-- Day 052 · Numeric Functions: ROUND, ABS and Friends — Rounding in different ways
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    3.5167                AS Value,
    ROUND(3.5167, 2)      AS Round2,
    ROUND(3.5167, 0)      AS Round0,
    ROUND(1234.5, -2)     AS RoundHundreds,
    CEILING(3.1)          AS Up,
    FLOOR(3.9)            AS Down;
