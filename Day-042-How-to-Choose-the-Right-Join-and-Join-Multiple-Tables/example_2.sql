-- Day 042 · How to Choose the Right Join and Join Multiple Tables — Sales by country and category
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT c.Country, p.Category, SUM(o.Sales) AS TotalSales
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
JOIN Products  AS p ON o.ProductID  = p.ProductID
GROUP BY c.Country, p.Category
ORDER BY c.Country, TotalSales DESC;
