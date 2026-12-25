-- Day 007 · Expressions and Calculated Columns in SELECT — Calculated columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    ProductName,
    Price,
    Price * 1.18          AS PriceWithGST,
    Price * 0.90          AS PriceAfter10PctOff,
    Price - 1000          AS PriceMinus1000
FROM Products;
