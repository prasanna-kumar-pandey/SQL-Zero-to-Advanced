# Day 075 · Subqueries in FROM and SELECT

_Advanced SQL Techniques_

## Subquery in FROM (derived table)
The inner query builds a temporary table that the outer query uses like any table:
```sql
SELECT AVG(TotalSpent)
FROM (
    SELECT CustomerID, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS CustomerTotals;           -- an alias is REQUIRED
```
Use it to aggregate in two steps, to filter on window function results, or to join pre-aggregated data.

## Subquery in SELECT
Adds a calculated column; must return **one value per row**:
```sql
SELECT ProductName,
       (SELECT COUNT(*) FROM Orders o WHERE o.ProductID = p.ProductID) AS TimesOrdered
FROM Products p;
```
This one is **correlated** (uses `p.ProductID`). It is easy to read but can be slow on big tables: a JOIN + GROUP BY often does the same work once.

## Subquery in JOIN
```sql
FROM Customers c
LEFT JOIN (SELECT CustomerID, SUM(Sales) AS Spent FROM Orders GROUP BY CustomerID) s
    ON c.CustomerID = s.CustomerID
```
Pre-aggregating before joining avoids the fan-out problem.

## Examples

### Example 1: Two-step aggregation  ([`example_1.sql`](example_1.sql))

```sql
-- Average spending per customer (first total per customer, then the average of those)
SELECT AVG(TotalSpent * 1.0) AS AvgCustomerSpending, MAX(TotalSpent) AS TopCustomerSpending
FROM (
    SELECT CustomerID, SUM(Sales) AS TotalSpent
    FROM Orders
    GROUP BY CustomerID
) AS CustomerTotals;
```

### Example 2: A scalar subquery as a column  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    p.ProductName,
    p.Price,
    (SELECT COUNT(*) FROM Orders AS o WHERE o.ProductID = p.ProductID)  AS TimesOrdered,
    (SELECT AVG(Price) FROM Products)                                  AS AvgPrice
FROM Products AS p
ORDER BY TimesOrdered DESC;
```

### Example 3: Joining to a pre-aggregated subquery  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    c.FirstName,
    c.Country,
    COALESCE(s.Orders, 0)  AS Orders,
    COALESCE(s.Spent, 0)   AS Spent
FROM Customers AS c
LEFT JOIN (
    SELECT CustomerID, COUNT(*) AS Orders, SUM(Sales) AS Spent
    FROM Orders
    GROUP BY CustomerID
) AS s ON c.CustomerID = s.CustomerID
ORDER BY Spent DESC;
```

## Practice

1. The average number of orders per sales person (two steps).
2. Each employee with the number of employees in their department (subquery in SELECT).
3. Each category with its total sales, using a subquery in the JOIN.
4. Rank customers by spending and keep the top 3 (window function inside a FROM subquery).

---

[⬅ Day 074](../Day-074-Subqueries-Basics-Types-and-Where-They-Go/README.md) · [🏠 Home](../README.md) · [Day 076 ➡](../Day-076-Subqueries-in-WHERE-IN-ANY-and-ALL/README.md)
