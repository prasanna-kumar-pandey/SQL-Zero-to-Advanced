# Day 083 · Views

_Advanced SQL Techniques_

## What is a view?
A **view** is a **saved query** that looks like a table. It stores no data (except indexed views): each time you query it, its query runs on the current data.
```sql
CREATE VIEW vw_OrderDetails AS
SELECT o.OrderID, c.FirstName, p.ProductName, o.Sales
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products  p ON o.ProductID  = p.ProductID;

SELECT * FROM vw_OrderDetails WHERE Sales > 20000;
```

## Why use views?
| Reason | Example |
|--------|---------|
| **hide complexity** | analysts query one view instead of 5 joins |
| **reuse business logic** | the definition of "active customer" lives in one place |
| **security** | give access to the view but not the tables; hide salary columns (column-level) or other regions' rows (row-level) |
| **stable interface** | tables can change behind the view |
| **multiple languages / names** | present friendly column names |

## Commands
`CREATE VIEW`, `CREATE OR ALTER VIEW` (2016 SP1+), `ALTER VIEW`, `DROP VIEW`. `CREATE VIEW` must be the only statement in its batch (use `GO` in SSMS). No `ORDER BY` inside a view (sort when you query it).

Performance: a view is not faster than its query. An **indexed view** (SQL Server) or **materialized view** (PostgreSQL, Oracle) stores the result.

## Examples

### Example 1: A view that hides joins  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: A view for security: no salaries, only one department  ([`example_2.sql`](example_2.sql))

```sql
DROP VIEW IF EXISTS vw_SalesTeam;
GO
CREATE VIEW vw_SalesTeam AS
SELECT EmployeeID, FirstName, LastName, Department      -- Salary and BirthDate are hidden
FROM Employees
WHERE Department = 'Sales';                             -- only Sales rows
GO
SELECT * FROM vw_SalesTeam;
DROP VIEW vw_SalesTeam;
```

### Example 3: A monthly summary view and changing it  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] CREATE OR ALTER
CREATE OR ALTER VIEW vw_MonthlySales AS
SELECT DATETRUNC(month, OrderDate) AS MonthStart, COUNT(*) AS Orders, SUM(Sales) AS Sales
FROM Orders
GROUP BY DATETRUNC(month, OrderDate);
GO
SELECT * FROM vw_MonthlySales ORDER BY MonthStart;
GO
CREATE OR ALTER VIEW vw_MonthlySales AS          -- change the definition: exclude cancelled orders
SELECT DATETRUNC(month, OrderDate) AS MonthStart, COUNT(*) AS Orders, SUM(Sales) AS Sales
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY DATETRUNC(month, OrderDate);
GO
SELECT * FROM vw_MonthlySales ORDER BY MonthStart;
DROP VIEW vw_MonthlySales;
```

## Practice

1. Create a view of customers with their total orders and spending.
2. Create a view of Indian customers only and query it.
3. Find the definition of a view: `SELECT OBJECT_DEFINITION(OBJECT_ID('vw_...'))` or `sp_helptext`.
4. What happens to the view's result when you insert a new order?

---

[⬅ Day 082](../Day-082-CTE-vs-Subqueries-vs-Temp-Tables-vs-Views/README.md) · [🏠 Home](../README.md) · [Day 084 ➡](../Day-084-CTAS-and-Temporary-Tables/README.md)
