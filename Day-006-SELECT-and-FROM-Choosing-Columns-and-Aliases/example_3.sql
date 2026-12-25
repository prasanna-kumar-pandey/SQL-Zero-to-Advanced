-- Day 006 · SELECT and FROM: Choosing Columns and Aliases — Static values next to real columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    'ShopDB'   AS Source,               -- same text on every row
    2025       AS ReportYear,
    ProductName,
    Price
FROM Products;
