-- Day 082 · CTE vs Subqueries vs Temp Tables vs Views — A table variable for a small list
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] table variables
DECLARE @VipCountries TABLE (Country VARCHAR(50));
INSERT INTO @VipCountries VALUES ('India'), ('USA');

SELECT c.FirstName, c.Country
FROM Customers AS c
JOIN @VipCountries AS v ON c.Country = v.Country;
