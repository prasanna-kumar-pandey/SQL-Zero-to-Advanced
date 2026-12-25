# Day 037 · FULL JOIN

_Combining Data_

## Everything from both sides
`FULL JOIN` (= `FULL OUTER JOIN`) returns **all rows from both tables**: matches are combined, and rows without a partner appear with NULLs on the other side.
```
Left only rows   -> right columns NULL
Matching rows    -> both filled
Right only rows  -> left columns NULL
```
Uses:
- comparing two lists (which items are in A only, B only, or both)
- reconciliation between two systems (bank statement vs ledger)
- merging two partial data sets

> MySQL has no FULL JOIN: write `LEFT JOIN ... UNION ... RIGHT JOIN`.

## Examples

### Example 1: All customers and all orders  ([`example_1.sql`](example_1.sql))

```sql
SELECT c.CustomerID AS CustID, c.FirstName, o.OrderID, o.CustomerID AS OrderCustID
FROM Customers AS c
FULL JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID;
```

### Example 2: Reconciling two lists  ([`example_2.sql`](example_2.sql))

```sql
-- Which orders are in the current table only, in the archive only, or in both?
SELECT
    COALESCE(o.OrderID, a.OrderID) AS OrderID,
    CASE
        WHEN a.OrderID IS NULL THEN 'Orders only'
        WHEN o.OrderID IS NULL THEN 'Archive only'
        ELSE 'Both'
    END AS WhereFound
FROM Orders AS o
FULL JOIN OrdersArchive AS a ON o.OrderID = a.OrderID
ORDER BY OrderID;
```

### Example 3: FULL JOIN in MySQL style  ([`example_3.sql`](example_3.sql))

```sql
-- Emulate FULL JOIN with LEFT + RIGHT and UNION (works in every database)
SELECT p.ProductName, o.OrderID
FROM Products AS p LEFT JOIN Orders AS o ON p.ProductID = o.ProductID
UNION
SELECT p.ProductName, o.OrderID
FROM Products AS p RIGHT JOIN Orders AS o ON p.ProductID = o.ProductID;
```

## Practice

1. FULL JOIN Products and Orders. Which rows have NULL on each side?
2. Compare Customers' cities with Orders' ShipCity: which cities appear only on one side?
3. When would a FULL JOIN of Orders and Customers have a NULL customer? (Think about bad data.)
4. Write example 1 for MySQL.

---

[⬅ Day 036](../Day-036-RIGHT-JOIN/README.md) · [🏠 Home](../README.md) · [Day 038 ➡](../Day-038-LEFT-ANTI-JOIN-Rows-Without-a-Match/README.md)
