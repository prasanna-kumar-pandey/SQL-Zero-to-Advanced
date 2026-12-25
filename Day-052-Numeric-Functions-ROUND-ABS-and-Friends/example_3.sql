-- Day 052 · Numeric Functions: ROUND, ABS and Friends — Numbers in real queries
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    Salary,
    ROUND(Salary / 12.0, 2)                        AS MonthlySalary,
    ABS(Salary - (SELECT AVG(Salary) FROM Employees)) AS DistanceFromAverage
FROM Employees;

SELECT AVG(Score) AS IntAverage, ROUND(AVG(Score * 1.0), 2) AS DecimalAverage FROM Customers;
