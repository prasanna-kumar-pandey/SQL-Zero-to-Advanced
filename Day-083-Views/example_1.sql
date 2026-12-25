-- Day 083 · Views — A view that hides joins
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP VIEW IF EXISTS vw_OrderDetails;
GO
CREATE VIEW vw_OrderDetails AS
SELECT
    o.OrderID, o.OrderDate, o.OrderStatus,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    c.Country,
    p.ProductName, p.Category,
    e.FirstName AS SalesPerson,
    o.Quantity, o.Sales
FROM Orders AS o
LEFT JOIN Customers AS c ON o.CustomerID = c.CustomerID
LEFT JOIN Products  AS p ON o.ProductID  = p.ProductID
LEFT JOIN Employees AS e ON o.SalesPersonID = e.EmployeeID;
GO
SELECT Category, SUM(Sales) AS Sales FROM vw_OrderDetails GROUP BY Category;
SELECT * FROM vw_OrderDetails WHERE Country = 'India' ORDER BY OrderDate;
DROP VIEW vw_OrderDetails;
