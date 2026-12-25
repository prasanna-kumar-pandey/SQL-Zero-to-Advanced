-- Day 011 · HAVING: Filtering Groups — WHERE and HAVING together
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Among delivered orders only, products whose total sales exceed 50,000
SELECT ProductID, SUM(Sales) AS DeliveredSales
FROM Orders
WHERE OrderStatus = 'Delivered'      -- row filter
GROUP BY ProductID
HAVING SUM(Sales) > 50000            -- group filter
ORDER BY DeliveredSales DESC;
