-- Day 084 · CTAS and Temporary Tables — A CTAS snapshot does not follow later changes
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Snapshot_Orders;
SELECT COUNT(*) AS OrderCount INTO Snapshot_Orders FROM Orders;

INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
VALUES (1018, 103, 2, 4, '2025-06-20', 'Pending', 1, 2500, '2025-06-20 12:00:00');

SELECT (SELECT OrderCount FROM Snapshot_Orders) AS InSnapshot,
       (SELECT COUNT(*) FROM Orders)            AS InTableNow;
DROP TABLE Snapshot_Orders;
