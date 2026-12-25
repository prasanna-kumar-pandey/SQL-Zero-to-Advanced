-- Day 098 · AI for Learning, Styling, Comments and Documentation — AI-generated documentation of a query
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

/*
=============================================================================
 Name    : Customer value report
 Purpose : One row per customer with orders, total spending, last order date
           and a value segment, for the sales team's monthly review.
 Source  : Customers, Orders (all statuses except Cancelled)
 Output  : FirstName, Orders, Spent, LastOrder, Segment
 Rules   : Segment = High (> 60,000), Medium (> 20,000), Low (otherwise or no orders)
 Notes   : Customers without orders are included with 0 orders (LEFT JOIN).
=============================================================================
*/
SELECT
    c.FirstName,
    COUNT(o.OrderID)          AS Orders,
    COALESCE(SUM(o.Sales), 0) AS Spent,
    MAX(o.OrderDate)          AS LastOrder,
    CASE WHEN COALESCE(SUM(o.Sales), 0) > 60000 THEN 'High'
         WHEN COALESCE(SUM(o.Sales), 0) > 20000 THEN 'Medium'
         ELSE 'Low' END       AS Segment
FROM Customers AS c
LEFT JOIN Orders AS o ON o.CustomerID = c.CustomerID AND o.OrderStatus <> 'Cancelled'
GROUP BY c.CustomerID, c.FirstName
ORDER BY Spent DESC;
