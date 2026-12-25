# Day 014 · Query Order and Execution Order: Putting It All Together

_Query Data (SELECT)_

## The order you WRITE a query
```
SELECT DISTINCT TOP n  columns, aggregates
FROM               table
WHERE              row condition
GROUP BY           columns
HAVING             group condition
ORDER BY           columns
```

## The order SQL RUNS it (logical execution order)
```
1. FROM        - get the table(s) (and joins)
2. WHERE       - keep matching rows
3. GROUP BY    - make groups
4. HAVING      - keep matching groups
5. SELECT      - calculate the columns and aliases
6. DISTINCT    - remove duplicates
7. ORDER BY    - sort
8. TOP/OFFSET  - cut the rows
```

## Why this matters
| Fact | Because |
|------|---------|
| an alias from SELECT **cannot** be used in WHERE | WHERE (2) runs before SELECT (5) |
| an alias **can** be used in ORDER BY | ORDER BY (7) runs after SELECT |
| aggregates cannot be in WHERE | groups do not exist yet at step 2 |
| `TOP` is applied after sorting | so `TOP` + `ORDER BY` gives the real top |

## Several queries in one script
Separate them with `;`. In SSMS each produces its own result grid. `GO` (SSMS only) separates **batches**: some statements (like `CREATE VIEW`) must be the first in their batch.

## Examples

### Example 1: One query with every clause  ([`example_1.sql`](example_1.sql))

```sql
-- Top 3 countries by average score, using only customers who joined before 2024,
-- and only countries with at least 2 such customers
SELECT TOP 3
    Country,
    COUNT(*)    AS Customers,
    AVG(Score)  AS AvgScore
FROM Customers
WHERE JoinDate < '2024-01-01'
GROUP BY Country
HAVING COUNT(*) >= 2
ORDER BY AvgScore DESC;
```

### Example 2: Aliases work in ORDER BY but not in WHERE  ([`example_2.sql`](example_2.sql))

```sql
-- Works: ORDER BY runs after SELECT
SELECT ProductName, Price * 1.18 AS PriceWithGST
FROM Products
ORDER BY PriceWithGST;

-- Error if you try:  WHERE PriceWithGST > 10000
-- Fix: repeat the expression in WHERE
SELECT ProductName, Price * 1.18 AS PriceWithGST
FROM Products
WHERE Price * 1.18 > 10000;
```

### Example 3: A practice set on ShopDB  ([`example_3.sql`](example_3.sql))

```sql
-- 1) Total sales per month of 2025 (month number)
SELECT MONTH(OrderDate) AS MonthNo, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY MONTH(OrderDate)
ORDER BY MonthNo;

-- 2) The best sales person by total sales (excluding cancelled orders)
SELECT TOP 1 SalesPersonID, SUM(Sales) AS TotalSales
FROM Orders
WHERE OrderStatus <> 'Cancelled'
GROUP BY SalesPersonID
ORDER BY TotalSales DESC;

-- 3) Distinct cities we shipped to, alphabetically
SELECT DISTINCT ShipCity
FROM Orders
ORDER BY ShipCity;
```

## Practice

1. Write the execution order from memory.
2. Find the 2 categories with the highest average price.
3. For each customer with more than one order, show the number of orders and the first order date, newest customers first.
4. Why does `SELECT Score * 2 AS S FROM Customers WHERE S > 1000` fail?

---

[⬅ Day 013](../Day-013-TOP-TOP-WITH-TIES-and-Paging-with-OFFSET-FETCH/README.md) · [🏠 Home](../README.md) · [Day 015 ➡](../Day-015-Data-Types-in-SQL-Server/README.md)
