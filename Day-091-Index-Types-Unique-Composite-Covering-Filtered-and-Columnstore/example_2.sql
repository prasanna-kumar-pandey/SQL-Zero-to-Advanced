-- Day 091 · Index Types: Unique, Composite, Covering, Filtered and Columnstore — Covering and filtered indexes
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] INCLUDE and WHERE in an index
CREATE NONCLUSTERED INDEX IX_Orders_Customer_Covering
    ON Orders (CustomerID) INCLUDE (OrderDate, Sales);
SELECT OrderDate, Sales FROM Orders WHERE CustomerID = 1;      -- answered from the index alone

CREATE NONCLUSTERED INDEX IX_Orders_OpenOnly
    ON Orders (OrderDate) WHERE OrderStatus IN ('Pending', 'Shipped');
SELECT OrderID FROM Orders WHERE OrderStatus = 'Pending' AND OrderDate >= '2025-04-01';

DROP INDEX IX_Orders_Customer_Covering ON Orders;
DROP INDEX IX_Orders_OpenOnly ON Orders;
