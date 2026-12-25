-- Day 076 · Subqueries in WHERE: IN, ANY and ALL — ANY and ALL
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Female employees who earn more than at least one male employee
SELECT FirstName, Salary FROM Employees
WHERE Gender = 'F'
  AND Salary > ANY (SELECT Salary FROM Employees WHERE Gender = 'M');

-- Products more expensive than every Furniture item
SELECT ProductName, Price FROM Products
WHERE Price > ALL (SELECT Price FROM Products WHERE Category = 'Furniture');
