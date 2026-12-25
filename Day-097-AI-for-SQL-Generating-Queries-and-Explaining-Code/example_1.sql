-- Day 097 · AI for SQL: Generating Queries and Explaining Code — Prompt and the generated query (checked on ShopDB)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

/* PROMPT
   You are a SQL Server expert. Using Orders and Customers (columns above), return for each
   country the number of customers with at least one delivered order and their total delivered
   sales, highest first. Use a CTE and comment each step.
*/
-- AI answer, checked and run on ShopDB:
WITH DeliveredOrders AS (            -- 1. keep only delivered orders
    SELECT CustomerID, Sales
    FROM Orders
    WHERE OrderStatus = 'Delivered'
)
SELECT
    c.Country,
    COUNT(DISTINCT d.CustomerID) AS CustomersWithDelivery,   -- 2. distinct customers per country
    SUM(d.Sales)                 AS DeliveredSales           -- 3. their total sales
FROM DeliveredOrders AS d
JOIN Customers AS c ON c.CustomerID = d.CustomerID
GROUP BY c.Country
ORDER BY DeliveredSales DESC;                                 -- 4. highest first
