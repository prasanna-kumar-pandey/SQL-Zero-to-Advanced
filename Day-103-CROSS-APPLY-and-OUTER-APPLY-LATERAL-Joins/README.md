# Day 103 · CROSS APPLY and OUTER APPLY (LATERAL Joins)

_Beyond the Basics_

## What APPLY does
`APPLY` runs a **table expression once for every row** of the left table, and that expression **may use columns of the current row**. A normal JOIN cannot do this: the right side of a JOIN cannot refer to the left side.

| Operator | Rows of the left table with no result on the right |
|----------|----------------------------------------------------|
| `CROSS APPLY` | are dropped (like INNER JOIN) |
| `OUTER APPLY` | are kept, right columns are NULL (like LEFT JOIN) |

## Typical uses
1. **Top N per group**: the 2 biggest orders of each customer (`TOP` + `ORDER BY` inside APPLY).
2. **Calling a table-valued function** for each row: `CROSS APPLY dbo.fn_OrdersOf(c.CustomerID)`.
3. **Unpivoting** columns into rows with a `VALUES` list.
4. **Naming a calculation once** and reusing it in SELECT, WHERE and ORDER BY.
5. **Splitting strings** per row: `CROSS APPLY STRING_SPLIT(t.Tags, ',')`.

## APPLY vs. window functions
For top-N per group you can also use `ROW_NUMBER()` in a subquery. APPLY is often faster when the outer table is small and there is an index on the inner table's join column (it does a few small seeks instead of numbering every row).

## Other databases
PostgreSQL and MySQL 8: `CROSS JOIN LATERAL (...)` and `LEFT JOIN LATERAL (...) ON TRUE`. Oracle 12c+ supports both `APPLY` and `LATERAL`.

## Examples

### Example 1: Top 2 orders of every customer  ([`example_1.sql`](example_1.sql))

```sql
SELECT c.CustomerID, c.FirstName, t.OrderID, t.Sales
FROM Customers AS c
CROSS APPLY (
    SELECT TOP 2 o.OrderID, o.Sales
    FROM Orders AS o
    WHERE o.CustomerID = c.CustomerID          -- uses the current customer row
    ORDER BY o.Sales DESC
) AS t
ORDER BY c.CustomerID, t.Sales DESC;
-- Lukas has no orders, so he is not in the result.
```

### Example 2: OUTER APPLY keeps customers without orders  ([`example_2.sql`](example_2.sql))

```sql
-- Latest order of every customer (NULL for customers who never ordered)
SELECT c.FirstName, lastorder.OrderID, lastorder.OrderDate, lastorder.OrderStatus
FROM Customers AS c
OUTER APPLY (
    SELECT TOP 1 o.OrderID, o.OrderDate, o.OrderStatus
    FROM Orders AS o
    WHERE o.CustomerID = c.CustomerID
    ORDER BY o.OrderDate DESC
) AS lastorder
ORDER BY c.CustomerID;
```

### Example 3: Unpivot columns into rows and name a calculation once  ([`example_3.sql`](example_3.sql))

```sql
-- Each order's two dates as separate rows
SELECT o.OrderID, d.DateType, d.TheDate
FROM Orders AS o
CROSS APPLY (VALUES ('Ordered', o.OrderDate), ('Shipped', o.ShipDate)) AS d(DateType, TheDate)
WHERE o.OrderID <= 1003
ORDER BY o.OrderID, d.DateType;

-- Compute the order value once, then use it in SELECT, WHERE and ORDER BY
SELECT o.OrderID, p.ProductName, calc.OrderValue
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
CROSS APPLY (SELECT o.Quantity * p.Price AS OrderValue) AS calc
WHERE calc.OrderValue > 20000
ORDER BY calc.OrderValue DESC;
```

## Practice

1. For every product, show its 3 most recent orders (product name, order id, date).
2. For every employee, show the number of orders they sold and their biggest sale, keeping employees who sold nothing.
3. Unpivot Customers so that City and Country appear as two rows per customer.
4. Write example 1 again with ROW_NUMBER() and compare the results.
5. In PostgreSQL syntax, write example 2 with `LEFT JOIN LATERAL`.

---

[⬅ Day 102](../Day-102-Subtotals-and-Grand-Totals-ROLLUP-CUBE-and-GROUPING-SETS/README.md) · [🏠 Home](../README.md) · [Day 104 ➡](../Day-104-Database-Design-Keys-ER-Diagrams-and-Normalization-1NF-2NF-3NF/README.md)
