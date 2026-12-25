-- Day 015 · Data Types in SQL Server — See the data types of ShopDB's columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN ('Customers', 'Orders')
ORDER BY TABLE_NAME, ORDINAL_POSITION;
