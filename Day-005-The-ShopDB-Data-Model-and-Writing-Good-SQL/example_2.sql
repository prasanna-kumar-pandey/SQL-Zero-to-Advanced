-- Day 005 · The ShopDB Data Model and Writing Good SQL — Find the "special" rows that later lessons use
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- A customer with no orders (Lukas, ID 10): his ID never appears in Orders
SELECT DISTINCT CustomerID FROM Orders ORDER BY CustomerID;
-- A product never sold (Study Table, ID 106)
SELECT DISTINCT ProductID FROM Orders ORDER BY ProductID;
-- Who is whose manager? (EmployeeID with ManagerID)
SELECT EmployeeID, FirstName, ManagerID FROM Employees;
