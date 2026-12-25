-- Day 100 · AI for Translating Between Databases and Generating Sample Data — A query translated to three dialects
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- SQL Server (T-SQL), runs on ShopDB:
SELECT TOP 3
    CONCAT(FirstName, ' ', ISNULL(LastName, '')) AS FullName,
    LEN(FirstName)                               AS NameLength,
    DATEDIFF(day, JoinDate, '2025-12-31')        AS DaysAsMember
FROM Customers
ORDER BY DaysAsMember DESC;
/* MySQL:
SELECT CONCAT(FirstName, ' ', IFNULL(LastName, '')) AS FullName,
       CHAR_LENGTH(FirstName) AS NameLength,
       DATEDIFF('2025-12-31', JoinDate) AS DaysAsMember
FROM Customers ORDER BY DaysAsMember DESC LIMIT 3;

PostgreSQL:
SELECT CONCAT(FirstName, ' ', COALESCE(LastName, '')) AS FullName,
       LENGTH(FirstName) AS NameLength,
       DATE '2025-12-31' - JoinDate AS DaysAsMember
FROM Customers ORDER BY DaysAsMember DESC LIMIT 3;   */
