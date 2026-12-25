-- Day 004 · Setup: Install SQL Server and SSMS and Create ShopDB — Server and version information
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT @@VERSION AS VersionText;
SELECT DB_NAME() AS CurrentDatabase, SUSER_NAME() AS LoggedInAs, GETDATE() AS ServerTime;
EXEC sp_help 'Orders';       -- columns, types, keys and indexes of a table
