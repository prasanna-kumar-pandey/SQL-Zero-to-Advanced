-- Day 073 · Window Value Functions: FIRST_VALUE and LAST_VALUE — First and latest order of each customer and the gap to the cheapest product
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT DISTINCT
    CustomerID,
    FIRST_VALUE(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)       AS FirstOrder,
    FIRST_VALUE(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate DESC)  AS LatestOrder
FROM Orders
ORDER BY CustomerID;

SELECT ProductName, Category, Price,
       Price - FIRST_VALUE(Price) OVER (PARTITION BY Category ORDER BY Price) AS AboveCheapestInCategory
FROM Products;
