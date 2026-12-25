-- Day 069 · Window Ranking: RANK and DENSE_RANK — The Nth highest salary
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Second highest salary (works even with ties)
SELECT DISTINCT Salary
FROM (
    SELECT Salary, DENSE_RANK() OVER (ORDER BY Salary DESC) AS dr
    FROM Employees
) AS t
WHERE dr = 2;
