# Day 010 · GROUP BY: Summarising Data

_Query Data (SELECT)_

## The idea
`GROUP BY` puts rows with the **same value** into one group and returns **one row per group**, usually with an **aggregate** (summary) value:
| Function | Returns |
|----------|---------|
| `COUNT(*)` | number of rows |
| `SUM(col)` | total |
| `AVG(col)` | average |
| `MIN(col)` / `MAX(col)` | smallest / largest |

```sql
SELECT Country, COUNT(*) AS Customers
FROM Customers
GROUP BY Country;
```
Before: 10 customer rows. After: one row per country.

## The golden rule
Every column in the SELECT list must be **either in the GROUP BY or inside an aggregate function**. Otherwise SQL Server raises: *"Column ... is invalid in the select list because it is not contained in either an aggregate function or the GROUP BY clause."* (MySQL may run it anyway and return a random value; don't rely on that.)

- You can group by **several columns**: one row per unique combination.
- You can group by an expression: `GROUP BY YEAR(OrderDate)`.
- NULLs form their own group.

## Examples

### Example 1: Count and total per group  ([`example_1.sql`](example_1.sql))

```sql
-- How many customers in each country?
SELECT Country, COUNT(*) AS NumberOfCustomers
FROM Customers
GROUP BY Country;

-- Total sales per order status
SELECT OrderStatus, SUM(Sales) AS TotalSales, COUNT(*) AS Orders
FROM Orders
GROUP BY OrderStatus;
```

### Example 2: Several aggregates and several group columns  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    Department,
    COUNT(*)     AS Employees,
    AVG(Salary)  AS AvgSalary,
    MIN(Salary)  AS MinSalary,
    MAX(Salary)  AS MaxSalary
FROM Employees
GROUP BY Department;

-- One row per (country, city) combination
SELECT Country, City, COUNT(*) AS Customers
FROM Customers
GROUP BY Country, City
ORDER BY Country, City;
```

### Example 3: The golden rule in action  ([`example_3.sql`](example_3.sql))

```sql
-- Wrong (SQL Server error): FirstName is neither grouped nor aggregated
-- SELECT Country, FirstName, COUNT(*) FROM Customers GROUP BY Country;

-- Right: aggregate it, e.g. the alphabetically first name per country
SELECT Country, MIN(FirstName) AS AnyName, COUNT(*) AS Customers
FROM Customers
GROUP BY Country;
```

## Practice

1. Count the products in each category and find the average price per category.
2. Find total quantity and total sales per ProductID in Orders.
3. Count employees per gender in each department.
4. Explain the error you get when you add `City` to the SELECT of `SELECT Country, COUNT(*) FROM Customers GROUP BY Country`.

---

[⬅ Day 009](../Day-009-ORDER-BY-Sorting-the-Result/README.md) · [🏠 Home](../README.md) · [Day 011 ➡](../Day-011-HAVING-Filtering-Groups/README.md)
