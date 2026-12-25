# Day 102 · Subtotals and Grand Totals: ROLLUP, CUBE and GROUPING SETS

_Beyond the Basics_

## The problem
A report often needs **detail rows, subtotals and a grand total** together. With plain GROUP BY you would write several queries and glue them with UNION ALL. SQL has three shortcuts that do it in **one pass**.

| Option | Groups produced for `(Country, Category)` |
|--------|------------------------------------------|
| `GROUP BY ROLLUP(Country, Category)` | (Country, Category), (Country), () → a **hierarchy**: details, subtotal per country, grand total |
| `GROUP BY CUBE(Country, Category)` | (Country, Category), (Country), (Category), () → **every combination** |
| `GROUP BY GROUPING SETS ((Country), (Category), ())` | **exactly the groups you list** |

- The order of columns in ROLLUP matters (it goes from left to right, like Year → Month → Day). In CUBE it does not.
- `ROLLUP` of n columns gives n + 1 levels; `CUBE` gives 2ⁿ.
- In a subtotal row the "rolled up" columns are **NULL**.

## Telling subtotal NULLs from real NULLs
- `GROUPING(col)` returns **1** when the column was rolled up in that row (subtotal) and **0** otherwise.
- `GROUPING_ID(col1, col2, ...)` turns all those bits into one number (a level id), handy for sorting or filtering levels.
- Use `CASE WHEN GROUPING(Country) = 1 THEN 'All countries' ELSE Country END` to label totals.

## Other databases
- MySQL: `GROUP BY Country, Category WITH ROLLUP` (CUBE and GROUPING SETS are not available).
- PostgreSQL and Oracle: same syntax as SQL Server.

## Examples

### Example 1: ROLLUP: sales by country and category with subtotals and a grand total  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    CASE WHEN GROUPING(c.Country)  = 1 THEN 'ALL COUNTRIES'  ELSE c.Country  END AS Country,
    CASE WHEN GROUPING(p.Category) = 1 THEN 'All categories' ELSE p.Category END AS Category,
    SUM(o.Sales)  AS TotalSales,
    COUNT(*)      AS Orders,
    GROUPING_ID(c.Country, p.Category) AS LevelId      -- 0 = detail, 1 = country subtotal, 3 = grand total
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
JOIN Products  AS p ON o.ProductID = p.ProductID
GROUP BY ROLLUP(c.Country, p.Category)
ORDER BY GROUPING(c.Country), c.Country, GROUPING(p.Category), p.Category;
```

### Example 2: CUBE: every combination, then keep only the levels you need  ([`example_2.sql`](example_2.sql))

```sql
SELECT c.Country, o.OrderStatus, SUM(o.Sales) AS TotalSales,
       GROUPING_ID(c.Country, o.OrderStatus) AS LevelId
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY CUBE(c.Country, o.OrderStatus)
ORDER BY LevelId, c.Country, o.OrderStatus;

-- Only the per-status totals (Country rolled up, Status not): LevelId = 2
SELECT o.OrderStatus, SUM(o.Sales) AS TotalSales
FROM Orders AS o
JOIN Customers AS c ON o.CustomerID = c.CustomerID
GROUP BY CUBE(c.Country, o.OrderStatus)
HAVING GROUPING_ID(c.Country, o.OrderStatus) = 2;
```

### Example 3: GROUPING SETS: exactly the totals a dashboard needs  ([`example_3.sql`](example_3.sql))

```sql
-- Sales per month, per salesperson, and overall, in one query
SELECT
    MONTH(OrderDate)  AS OrderMonth,
    SalesPersonID,
    SUM(Sales)        AS TotalSales,
    CASE GROUPING_ID(MONTH(OrderDate), SalesPersonID)
         WHEN 1 THEN 'per month'
         WHEN 2 THEN 'per salesperson'
         WHEN 3 THEN 'grand total' END AS TotalType
FROM Orders
GROUP BY GROUPING SETS ((MONTH(OrderDate)), (SalesPersonID), ())
ORDER BY GROUPING_ID(MONTH(OrderDate), SalesPersonID), OrderMonth, SalesPersonID;

-- The same with UNION ALL (longer, and reads the table three times)
SELECT MONTH(OrderDate) AS OrderMonth, NULL AS SalesPersonID, SUM(Sales) AS TotalSales FROM Orders GROUP BY MONTH(OrderDate)
UNION ALL
SELECT NULL, SalesPersonID, SUM(Sales) FROM Orders GROUP BY SalesPersonID
UNION ALL
SELECT NULL, NULL, SUM(Sales) FROM Orders;
```

## Practice

1. Show total sales by year and month with month subtotals per year and a grand total (ROLLUP on YEAR and MONTH).
2. With CUBE on Category and OrderStatus, show only the rows where both columns are rolled up or neither is.
3. Employees: number of employees and average salary per Department and Gender, per Department, and overall.
4. Why does `ROLLUP(Country, Category)` give different subtotals from `ROLLUP(Category, Country)`?
5. Replace every subtotal NULL with the word 'Total' using GROUPING.

---

[⬅ Day 101](../Day-101-AI-for-Performance-Optimization-and-a-Safe-AI-Workflow/README.md) · [🏠 Home](../README.md) · [Day 103 ➡](../Day-103-CROSS-APPLY-and-OUTER-APPLY-LATERAL-Joins/README.md)
