-- Day 099 · AI for Errors: Explaining Messages and Fixing Bugs — Fixing the GROUP BY error
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Broken (error: City is not in GROUP BY or an aggregate):
--   SELECT Country, City, COUNT(*) FROM Customers GROUP BY Country;
-- AI explanation: every selected column must be grouped or aggregated. Fix A: group by both.
SELECT Country, City, COUNT(*) AS Customers
FROM Customers
GROUP BY Country, City;
-- Fix B: aggregate the city names
SELECT Country, STRING_AGG(City, ', ') AS Cities, COUNT(*) AS Customers
FROM Customers
GROUP BY Country;
