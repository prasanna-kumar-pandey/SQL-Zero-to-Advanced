# Day 042 · How to Choose the Right Join and Join Multiple Tables

_Combining Data_

## Decision guide
| Question | Join |
|----------|------|
| only rows that match in both? | **INNER** |
| all rows of the main table, extra info if available? | **LEFT** (main table first) |
| everything from both, matched where possible? | **FULL** |
| rows of A with no match in B? | **LEFT ANTI** (`LEFT JOIN ... WHERE b.key IS NULL` or `NOT EXISTS`) |
| rows that don't match on either side? | **FULL ANTI** |
| every combination? | **CROSS** |
| rows related to other rows of the same table? | **SELF** |

## Joining many tables
Start from the **main table** (the one whose rows you want to keep, often the "fact" table like Orders) and LEFT JOIN the lookups one by one:
```sql
SELECT o.OrderID, c.FirstName AS Customer, p.ProductName, e.FirstName AS SalesPerson
FROM Orders AS o
LEFT JOIN Customers AS c ON o.CustomerID = c.CustomerID
LEFT JOIN Products  AS p ON o.ProductID  = p.ProductID
LEFT JOIN Employees AS e ON o.SalesPersonID = e.EmployeeID;
```
- Every join needs its own `ON`.
- Mixing INNER and LEFT: an INNER JOIN after a LEFT JOIN can remove the rows the LEFT JOIN kept. Keep LEFT all the way when you want to keep the main rows.
- Check the row count after each new join: if it grows unexpectedly, the join key is not unique on the lookup side (**fan-out**).

## Examples

### Example 1: The full order report from four tables  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    o.OrderID,
    o.OrderDate,
    c.FirstName    AS Customer,
    p.ProductName,
    p.Category,
    e.FirstName    AS SalesPerson,
    o.Quantity,
    o.Sales
FROM Orders AS o
LEFT JOIN Customers AS c ON o.CustomerID    = c.CustomerID
LEFT JOIN Products  AS p ON o.ProductID     = p.ProductID
LEFT JOIN Employees AS e ON o.SalesPersonID = e.EmployeeID
ORDER BY o.OrderID;
```

### Example 2: Sales by country and category  ([`example_2.sql`](example_2.sql))

```sql
SELECT c.Country, p.Category, SUM(o.Sales) AS TotalSales
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
JOIN Products  AS p ON o.ProductID  = p.ProductID
GROUP BY c.Country, p.Category
ORDER BY c.Country, TotalSales DESC;
```

### Example 3: Detecting fan-out: check counts after each join  ([`example_3.sql`](example_3.sql))

```sql
SELECT COUNT(*) AS OrdersOnly FROM Orders;
SELECT COUNT(*) AS AfterCustomerJoin FROM Orders o JOIN Customers c ON o.CustomerID = c.CustomerID;
-- Joining the archive on CustomerID (not unique there) multiplies rows:
SELECT COUNT(*) AS AfterArchiveJoin
FROM Orders o JOIN OrdersArchive a ON o.CustomerID = a.CustomerID;
```

## Practice

1. Which join for "all employees and the categories they have sold"? Write it.
2. Show each order with the customer's full name, the product, and the manager of the sales person.
3. Total sales per sales person and per customer country.
4. Explain the row count of the last query in example 3.

---

[⬅ Day 041](../Day-041-SELF-JOIN-A-Table-Joined-to-Itself/README.md) · [🏠 Home](../README.md) · [Day 043 ➡](../Day-043-Set-Operators-Rules-and-UNION/README.md)
