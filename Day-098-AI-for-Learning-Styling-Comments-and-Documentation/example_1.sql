-- Day 098 · AI for Learning, Styling, Comments and Documentation — Before and after AI styling
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Before (hard to read):
select c.country,count(o.orderid) n,sum(o.sales) s from customers c left join orders o on c.customerid=o.customerid where c.score>500 group by c.country order by s desc;

-- After asking the AI to restyle and comment (same logic):
SELECT
    c.Country,
    COUNT(o.OrderID) AS NumberOfOrders,     -- orders of customers above score 500
    SUM(o.Sales)     AS TotalSales
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE c.Score > 500                         -- only good customers
GROUP BY c.Country
ORDER BY TotalSales DESC;
