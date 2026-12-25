-- Day 085 · Stored Procedures: Basics — Inspecting and removing procedures
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT name, create_date, modify_date FROM sys.procedures;
EXEC sp_helptext 'dbo.GetSalesSummary';
DROP PROCEDURE IF EXISTS dbo.GetSalesSummary;
DROP PROCEDURE IF EXISTS dbo.DailyReport;
