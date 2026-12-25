-- Day 011 · HAVING: Filtering Groups — Keep only big groups
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Countries with more than one customer
SELECT Country, COUNT(*) AS Customers
FROM Customers
GROUP BY Country
HAVING COUNT(*) > 1;
