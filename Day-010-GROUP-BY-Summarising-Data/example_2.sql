-- Day 010 · GROUP BY: Summarising Data — Several aggregates and several group columns
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    Department,
    COUNT(*)     AS Employees,
    AVG(Salary)  AS AvgSalary,
    MIN(Salary)  AS MinSalary,
    MAX(Salary)  AS MaxSalary
FROM Employees
GROUP BY Department;

-- One row per (country, city) combination
SELECT Country, City, COUNT(*) AS Customers
FROM Customers
GROUP BY Country, City
ORDER BY Country, City;
