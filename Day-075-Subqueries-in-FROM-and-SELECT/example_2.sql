-- Day 075 · Subqueries in FROM and SELECT — A scalar subquery as a column
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    p.ProductName,
    p.Price,
    (SELECT COUNT(*) FROM Orders AS o WHERE o.ProductID = p.ProductID)  AS TimesOrdered,
    (SELECT AVG(Price) FROM Products)                                  AS AvgPrice
FROM Products AS p
ORDER BY TimesOrdered DESC;
