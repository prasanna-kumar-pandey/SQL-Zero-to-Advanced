-- Day 076 · Subqueries in WHERE: IN, ANY and ALL — The same results with MIN and MAX
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT FirstName, Salary FROM Employees
WHERE Gender = 'F'
  AND Salary > (SELECT MIN(Salary) FROM Employees WHERE Gender = 'M');

SELECT ProductName, Price FROM Products
WHERE Price > (SELECT MAX(Price) FROM Products WHERE Category = 'Furniture');
