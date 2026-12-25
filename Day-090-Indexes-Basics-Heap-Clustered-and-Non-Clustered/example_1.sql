-- Day 090 · Indexes Basics: Heap, Clustered and Non-Clustered — Creating indexes
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Non-clustered index for searches by customer
CREATE INDEX IX_Orders_CustomerID ON Orders (CustomerID);

-- Composite index: filter by status, then sort by date
CREATE INDEX IX_Orders_Status_Date ON Orders (OrderStatus, OrderDate);

-- Queries that can use them
SELECT OrderID, Sales FROM Orders WHERE CustomerID = 3;
SELECT OrderID, OrderDate FROM Orders WHERE OrderStatus = 'Delivered' ORDER BY OrderDate;

DROP INDEX IX_Orders_CustomerID;
DROP INDEX IX_Orders_Status_Date;
