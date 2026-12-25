-- Day 078 · Subqueries vs Joins — The cheapest product per category (MIN) with a join
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT p.Category, p.ProductName, p.Price
FROM Products AS p
JOIN (SELECT Category, MIN(Price) AS MinPrice FROM Products GROUP BY Category) AS m
  ON p.Category = m.Category AND p.Price = m.MinPrice
ORDER BY p.Category;
