-- Day 013 · TOP, TOP WITH TIES and Paging with OFFSET-FETCH — Top N with ORDER BY
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- The 3 most expensive products
SELECT TOP 3 ProductName, Price
FROM Products
ORDER BY Price DESC;

-- The 2 most recent orders
SELECT TOP 2 OrderID, OrderDate
FROM Orders
ORDER BY OrderDate DESC;
