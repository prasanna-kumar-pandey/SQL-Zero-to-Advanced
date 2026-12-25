-- Day 078 · Subqueries vs Joins — The biggest order of each customer (MAX) three ways
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- 1) Correlated subquery
SELECT o.CustomerID, o.OrderID, o.Sales
FROM Orders AS o
WHERE o.Sales = (SELECT MAX(x.Sales) FROM Orders AS x WHERE x.CustomerID = o.CustomerID);

-- 2) Join to a grouped subquery
SELECT o.CustomerID, o.OrderID, o.Sales
FROM Orders AS o
JOIN (SELECT CustomerID, MAX(Sales) AS MaxSales FROM Orders GROUP BY CustomerID) AS m
  ON o.CustomerID = m.CustomerID AND o.Sales = m.MaxSales;

-- 3) Window function
SELECT CustomerID, OrderID, Sales
FROM (SELECT CustomerID, OrderID, Sales,
             RANK() OVER (PARTITION BY CustomerID ORDER BY Sales DESC) AS r
      FROM Orders) AS t
WHERE r = 1;
