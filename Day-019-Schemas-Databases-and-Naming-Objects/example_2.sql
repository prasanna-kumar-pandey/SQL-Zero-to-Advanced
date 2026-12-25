-- Day 019 · Schemas, Databases and Naming Objects — Fully qualified names and the catalogue views
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT TABLE_SCHEMA, TABLE_NAME, TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_SCHEMA, TABLE_NAME;

-- These three mean the same table while connected to ShopDB:
-- SELECT * FROM ShopDB.dbo.Customers;   SELECT * FROM dbo.Customers;   SELECT * FROM Customers;
