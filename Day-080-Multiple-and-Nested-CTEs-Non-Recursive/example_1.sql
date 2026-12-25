-- Day 080 · Multiple and Nested CTEs (Non-Recursive) — A customer report pipeline
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

WITH
CustomerOrders AS (                 -- step 1: totals per customer
    SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS Spent, MAX(OrderDate) AS LastOrder
    FROM Orders
    GROUP BY CustomerID
),
CustomerRank AS (                   -- step 2: rank them (uses step 1)
    SELECT CustomerID, Spent, RANK() OVER (ORDER BY Spent DESC) AS SpendRank
    FROM CustomerOrders
),
CustomerSegment AS (                -- step 3: segment them
    SELECT CustomerID,
           CASE WHEN Spent > 60000 THEN 'High' WHEN Spent > 20000 THEN 'Medium' ELSE 'Low' END AS Segment
    FROM CustomerOrders
)
SELECT c.FirstName, o.Orders, o.Spent, o.LastOrder, r.SpendRank, s.Segment
FROM Customers AS c
LEFT JOIN CustomerOrders  AS o ON c.CustomerID = o.CustomerID
LEFT JOIN CustomerRank    AS r ON c.CustomerID = r.CustomerID
LEFT JOIN CustomerSegment AS s ON c.CustomerID = s.CustomerID
ORDER BY r.SpendRank;
