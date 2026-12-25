-- Day 052 · Numeric Functions: ROUND, ABS and Friends — ABS, POWER, SQRT and modulo
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ABS(-250)          AS AbsValue,
    POWER(2, 10)       AS TwoPow10,
    SQRT(144)          AS RootOf144,
    17 % 5             AS Remainder,
    CASE WHEN 17 % 2 = 0 THEN 'even' ELSE 'odd' END AS EvenOdd;
