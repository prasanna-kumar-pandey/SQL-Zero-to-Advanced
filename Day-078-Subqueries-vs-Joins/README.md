# Day 078 · Subqueries vs Joins

_Advanced SQL Techniques_

## Often the same question, two ways
| Question | Subquery | Join |
|----------|----------|------|
| customers with orders | `WHERE CustomerID IN (SELECT ...)` | `JOIN Orders ... ` + `DISTINCT` |
| customers without orders | `WHERE NOT EXISTS (...)` | `LEFT JOIN ... WHERE o.ID IS NULL` |
| the order(s) with the max sales | `WHERE Sales = (SELECT MAX(Sales) ...)` | join to a `MAX` per group subquery, or window |
| per-group max row | correlated subquery | join to grouped subquery / `ROW_NUMBER` |

## How to choose
- **Join** when you need **columns from both tables** in the result.
- **Subquery (IN / EXISTS)** when the second table is only used to **filter** (no duplicates created).
- For "row with the max per group", **ROW_NUMBER** is usually the clearest and fastest on modern databases.
- Modern optimisers often produce the same plan for IN/EXISTS/JOIN; write the **clearest** version, then check the execution plan if it is slow (Day 93).

Joins can **duplicate** rows (one-to-many); IN/EXISTS never do.

## Examples

### Example 1: Filtering: IN vs JOIN (duplicates!)  ([`example_1.sql`](example_1.sql))

```sql
-- Subquery: each customer once
SELECT FirstName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders);

-- Join: a customer appears once per order -> needs DISTINCT
SELECT DISTINCT c.FirstName
FROM Customers AS c
JOIN Orders AS o ON c.CustomerID = o.CustomerID;
```

### Example 2: The biggest order of each customer (MAX) three ways  ([`example_2.sql`](example_2.sql))

```sql
-- 1) Correlated subquery
SELECT o.CustomerID, o.OrderID, o.Sales
FROM Orders AS o
WHERE o.Sales = (SELECT MAX(x.Sales) FROM Orders AS x WHERE x.CustomerID = o.CustomerID);

-- 2) Join to a grouped subquery
SELECT o.CustomerID, o.OrderID, o.Sales
FROM Orders AS o
JOIN (SELECT CustomerID, MAX(Sales) AS MaxSales FROM Orders GROUP BY CustomerID) AS m
  ON o.CustomerID = m.CustomerID AND o.Sales = m.MaxSales;

-- 3) Window function
SELECT CustomerID, OrderID, Sales
FROM (SELECT CustomerID, OrderID, Sales,
             RANK() OVER (PARTITION BY CustomerID ORDER BY Sales DESC) AS r
      FROM Orders) AS t
WHERE r = 1;
```

### Example 3: The cheapest product per category (MIN) with a join  ([`example_3.sql`](example_3.sql))

```sql
SELECT p.Category, p.ProductName, p.Price
FROM Products AS p
JOIN (SELECT Category, MIN(Price) AS MinPrice FROM Products GROUP BY Category) AS m
  ON p.Category = m.Category AND p.Price = m.MinPrice
ORDER BY p.Category;
```

## Practice

1. Employees who handled at least one order: write it with IN, EXISTS and JOIN.
2. The latest order of each sales person, three ways.
3. Which version would you choose for a 100-million-row table, and how would you check?
4. Why does the JOIN in example 1 need DISTINCT?

---

[⬅ Day 077](../Day-077-Correlated-Subqueries-and-EXISTS/README.md) · [🏠 Home](../README.md) · [Day 079 ➡](../Day-079-CTE-Basics-WITH-and-Standalone-CTEs/README.md)
