-- Day 004 · Setup: Install SQL Server and SSMS and Create ShopDB — Check that the setup worked
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

USE ShopDB;

-- One row per table with its number of rows
SELECT 'Customers' AS TableName, COUNT(*) AS NumberOfRows FROM Customers
UNION ALL SELECT 'Employees', COUNT(*) FROM Employees
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'OrdersArchive', COUNT(*) FROM OrdersArchive;
