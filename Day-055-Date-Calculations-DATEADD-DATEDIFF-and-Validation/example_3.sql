-- Day 055 · Date Calculations: DATEADD, DATEDIFF and Validation — Building dates and finding gaps between orders
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT DATEFROMPARTS(2025, 8, 15) AS IndependenceDay;
SELECT EOMONTH(DATEFROMPARTS(2028, 2, 1)) AS LeapFebEnd;

-- Days since each customer joined until their first order
SELECT c.FirstName, c.JoinDate, MIN(o.OrderDate) AS FirstOrder,
       DATEDIFF(day, c.JoinDate, MIN(o.OrderDate)) AS DaysToFirstOrder
FROM Customers AS c
JOIN Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName, c.JoinDate;
