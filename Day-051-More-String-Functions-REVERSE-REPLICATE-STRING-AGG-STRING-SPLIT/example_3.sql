-- Day 051 · More String Functions: REVERSE, REPLICATE, STRING_AGG, STRING_SPLIT — STRING_SPLIT and STUFF
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
SELECT value AS Skill
FROM STRING_SPLIT('SQL,Python,MATLAB,Power BI', ',');

SELECT STUFF('9876543210', 3, 6, '******') AS Masked;
SELECT STRING_AGG(FirstName, ', ') WITHIN GROUP (ORDER BY FirstName) AS SortedNames FROM Employees;
