# Day 011 · HAVING: Filtering Groups

_Query Data (SELECT)_

## WHERE vs HAVING
| | `WHERE` | `HAVING` |
|--|---------|----------|
| Filters | **rows**, before grouping | **groups**, after grouping |
| Can use aggregates? | **No** (`WHERE SUM(Sales) > 1000` is an error) | **Yes** |
| Position | after `FROM` | after `GROUP BY` |

```sql
SELECT Country, AVG(Score) AS AvgScore
FROM Customers
WHERE Score IS NOT NULL      -- 1. remove rows first
GROUP BY Country             -- 2. make groups
HAVING AVG(Score) > 600;     -- 3. keep only some groups
```
Use `WHERE` whenever you can (it reduces the data early); use `HAVING` only for conditions on aggregated values.

> In SQL Server you must repeat the aggregate in HAVING (`HAVING AVG(Score) > 600`), not the alias (`HAVING AvgScore > 600` fails). MySQL allows the alias.

## Examples

### Example 1: Keep only big groups  ([`example_1.sql`](example_1.sql))

```sql
-- Countries with more than one customer
SELECT Country, COUNT(*) AS Customers
FROM Customers
GROUP BY Country
HAVING COUNT(*) > 1;
```

### Example 2: WHERE and HAVING together  ([`example_2.sql`](example_2.sql))

```sql
-- Among delivered orders only, products whose total sales exceed 50,000
SELECT ProductID, SUM(Sales) AS DeliveredSales
FROM Orders
WHERE OrderStatus = 'Delivered'      -- row filter
GROUP BY ProductID
HAVING SUM(Sales) > 50000            -- group filter
ORDER BY DeliveredSales DESC;
```

### Example 3: A typical business question  ([`example_3.sql`](example_3.sql))

```sql
-- Customers who placed at least 2 orders and spent more than 20,000 in total
SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS TotalSpent
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 2 AND SUM(Sales) > 20000;
```

## Practice

1. Show departments whose average salary is above 70,000.
2. Show sales persons (SalesPersonID) who handled more than 4 orders.
3. Show cities (ShipCity) with total sales above 30,000, ignoring cancelled orders.
4. Why can't the condition of question 1 go in WHERE?

---

[⬅ Day 010](../Day-010-GROUP-BY-Summarising-Data/README.md) · [🏠 Home](../README.md) · [Day 012 ➡](../Day-012-DISTINCT-Removing-Duplicate-Rows/README.md)
