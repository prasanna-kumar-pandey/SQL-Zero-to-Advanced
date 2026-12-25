-- Day 013 · TOP, TOP WITH TIES and Paging with OFFSET-FETCH — Paging through orders, 5 per page
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Page 1
SELECT OrderID, OrderDate, Sales
FROM Orders
ORDER BY OrderID
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;

-- Page 2
SELECT OrderID, OrderDate, Sales
FROM Orders
ORDER BY OrderID
OFFSET 5 ROWS FETCH NEXT 5 ROWS ONLY;
