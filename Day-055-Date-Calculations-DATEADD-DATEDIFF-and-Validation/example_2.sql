-- Day 055 · Date Calculations: DATEADD, DATEDIFF and Validation — Ages of employees
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    BirthDate,
    DATEDIFF(year, BirthDate, '2025-12-31') AS AgeAtYearEnd,
    DATEDIFF(year, BirthDate, '2025-06-30')
      - CASE WHEN DATEADD(year, DATEDIFF(year, BirthDate, '2025-06-30'), BirthDate) > '2025-06-30'
             THEN 1 ELSE 0 END             AS ExactAgeOn30June
FROM Employees;
