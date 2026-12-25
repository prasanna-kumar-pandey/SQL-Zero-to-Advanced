-- Day 004 · Setup: Install SQL Server and SSMS and Create ShopDB — List the tables and columns from the system catalogue
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- INFORMATION_SCHEMA is a standard set of views describing the database
SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_NAME;

SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Orders'
ORDER BY ORDINAL_POSITION;
