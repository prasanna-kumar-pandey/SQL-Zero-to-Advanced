-- Day 010 · GROUP BY: Summarising Data — The golden rule in action
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Wrong (SQL Server error): FirstName is neither grouped nor aggregated
-- SELECT Country, FirstName, COUNT(*) FROM Customers GROUP BY Country;

-- Right: aggregate it, e.g. the alphabetically first name per country
SELECT Country, MIN(FirstName) AS AnyName, COUNT(*) AS Customers
FROM Customers
GROUP BY Country;
