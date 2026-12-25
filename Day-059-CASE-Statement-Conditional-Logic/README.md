# Day 059 · CASE Statement: Conditional Logic

_Row-Level Functions_

## Searched CASE
```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ELSE default_result          -- optional; without ELSE the result is NULL
END
```
- Conditions are checked **top to bottom**; the **first true** wins. Order them from the most specific.
- All results must have **compatible types** (don't mix text and numbers).
- CASE can be used anywhere an expression is allowed: SELECT, WHERE, ORDER BY, GROUP BY, inside aggregates.

## Simple (quick) CASE
Compares one expression with values:
```sql
CASE Gender WHEN 'M' THEN 'Male' WHEN 'F' THEN 'Female' ELSE 'Other' END
```

## IIF (SQL Server)
A short form for two outcomes: `IIF(Score >= 500, 'Good', 'Low')`. (MySQL: `IF()`.)

Use cases: **categorising** values into buckets, **mapping** codes to labels, **handling NULLs**, **custom sort orders**, **conditional aggregation** (next day).

## Examples

### Example 1: Categorising into buckets  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName,
    Score,
    CASE
        WHEN Score >= 800 THEN 'Gold'
        WHEN Score >= 500 THEN 'Silver'
        WHEN Score IS NOT NULL THEN 'Bronze'
        ELSE 'No score'
    END AS Tier
FROM Customers
ORDER BY Score DESC;
```

### Example 2: Simple CASE for mapping codes  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    FirstName,
    Gender,
    CASE Gender WHEN 'M' THEN 'Male' WHEN 'F' THEN 'Female' ELSE 'Not given' END AS GenderText,
    CASE Department
        WHEN 'Sales' THEN 'Revenue team'
        WHEN 'IT' THEN 'Tech team'
        ELSE 'Support team'
    END AS Team
FROM Employees;
```

### Example 3: CASE in ORDER BY and IIF  ([`example_3.sql`](example_3.sql))

```sql
-- Custom order of statuses
SELECT OrderID, OrderStatus
FROM Orders
ORDER BY CASE OrderStatus
             WHEN 'Pending' THEN 1
             WHEN 'Shipped' THEN 2
             WHEN 'Delivered' THEN 3
             ELSE 4
         END, OrderID;

SELECT ProductName, Price, IIF(Price > 10000, 'Premium', 'Standard') AS Segment
FROM Products;
```

## Practice

1. Label products as 'Budget' (< 2000), 'Mid' (2000–20000) and 'High' (> 20000).
2. Show each order's quarter as text 'Q1'…'Q4' with CASE.
3. Sort customers: India first, then the rest alphabetically by country.
4. What does a CASE without ELSE return when nothing matches?

---

[⬅ Day 058](../Day-058-IS-NULL-in-Practice-NULL-Empty-and-Blank-Values/README.md) · [🏠 Home](../README.md) · [Day 060 ➡](../Day-060-CASE-Use-Cases-Conditional-Aggregation-and-Data-Cleaning/README.md)
