-- Day 059 · CASE Statement: Conditional Logic — Simple CASE for mapping codes
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    FirstName,
    Gender,
    CASE Gender WHEN 'M' THEN 'Male' WHEN 'F' THEN 'Female' ELSE 'Not given' END AS GenderText,
    CASE Department
        WHEN 'Sales' THEN 'Revenue team'
        WHEN 'IT' THEN 'Tech team'
        ELSE 'Support team'
    END AS Team
FROM Employees;
