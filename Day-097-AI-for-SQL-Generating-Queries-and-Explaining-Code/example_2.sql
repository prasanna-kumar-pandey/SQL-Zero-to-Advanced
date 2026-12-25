-- Day 097 · AI for SQL: Generating Queries and Explaining Code — Asking the AI to explain a query
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

/* PROMPT
   Explain this query step by step for a beginner, in execution order:
*/
SELECT TOP 3 p.Category, COUNT(*) AS Orders
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY p.Category
HAVING COUNT(*) >= 2
ORDER BY Orders DESC;
/* A good explanation should say:
   1. FROM/JOIN: each order gets its product's category (one row per order).
   2. WHERE: cancelled orders are removed.
   3. GROUP BY: one group per category.
   4. HAVING: categories with fewer than 2 orders are removed.
   5. SELECT: the category and its number of orders.
   6. ORDER BY + TOP 3: the three categories with most orders.   */
