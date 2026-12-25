-- Day 019 · Schemas, Databases and Naming Objects — Create and remove a whole database
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
USE master;
GO
CREATE DATABASE SchoolDB;
GO
USE SchoolDB;
CREATE TABLE Students (StudentID INT PRIMARY KEY, Name VARCHAR(50));
GO
USE master;
DROP DATABASE SchoolDB;
GO
USE ShopDB;
