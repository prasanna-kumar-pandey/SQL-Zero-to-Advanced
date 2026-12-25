-- Day 007 · Expressions and Calculated Columns in SELECT — Unit price and integer division
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID,
    Sales,
    Quantity,
    Sales / Quantity              AS UnitPrice,
    Sales % 1000                  AS RemainderOf1000
FROM Orders;

SELECT 7 / 2 AS IntDivision, 7 / 2.0 AS DecimalDivision, 7 % 2 AS Remainder;
