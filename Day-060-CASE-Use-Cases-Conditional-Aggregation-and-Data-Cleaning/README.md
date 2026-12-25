# Day 060 · CASE Use Cases: Conditional Aggregation and Data Cleaning

_Row-Level Functions_

## Conditional aggregation (pivoting)
Put CASE **inside** an aggregate to count or sum only some rows, giving one column per condition:
```sql
SELECT
    SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) AS Delivered,
    SUM(CASE WHEN OrderStatus = 'Pending'   THEN 1 ELSE 0 END) AS Pending
FROM Orders;
```
This turns rows into columns (a **pivot**) and works in every database. (SQL Server also has a `PIVOT` operator, Day 88.)

## Other common uses
| Use | Example |
|-----|---------|
| flags (0/1) | `CASE WHEN ShipDate IS NULL THEN 1 ELSE 0 END AS IsOpen` |
| cleaning inconsistent values | `CASE WHEN Country IN ('IN', 'IND', 'India') THEN 'India' ... END` |
| NULL handling with logic | `CASE WHEN Score IS NULL THEN AVG_SCORE ELSE Score END` |
| safe division | `CASE WHEN Qty = 0 THEN NULL ELSE Sales / Qty END` |
| GROUP BY buckets | `GROUP BY CASE WHEN Price > 10000 THEN 'High' ELSE 'Low' END` |

## Examples

### Example 1: Pivot order statuses into columns  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    YEAR(OrderDate) AS OrderYear,
    SUM(CASE WHEN OrderStatus = 'Delivered' THEN 1 ELSE 0 END) AS Delivered,
    SUM(CASE WHEN OrderStatus = 'Shipped'   THEN 1 ELSE 0 END) AS Shipped,
    SUM(CASE WHEN OrderStatus = 'Pending'   THEN 1 ELSE 0 END) AS Pending,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS Cancelled,
    COUNT(*)                                                   AS Total
FROM Orders
GROUP BY YEAR(OrderDate);
```

### Example 2: Sales per category as columns, per month as rows  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    MONTH(o.OrderDate) AS MonthNo,
    SUM(CASE WHEN p.Category = 'Electronics' THEN o.Sales ELSE 0 END) AS Electronics,
    SUM(CASE WHEN p.Category = 'Accessories' THEN o.Sales ELSE 0 END) AS Accessories,
    SUM(CASE WHEN p.Category = 'Furniture'   THEN o.Sales ELSE 0 END) AS Furniture
FROM Orders AS o
JOIN Products AS p ON o.ProductID = p.ProductID
GROUP BY MONTH(o.OrderDate)
ORDER BY MonthNo;
```

### Example 3: Grouping by CASE buckets and cleaning values  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    CASE WHEN Salary >= 90000 THEN 'High'
         WHEN Salary >= 70000 THEN 'Medium'
         ELSE 'Low' END              AS SalaryBand,
    COUNT(*)                         AS Employees,
    AVG(Salary)                      AS AvgSalary
FROM Employees
GROUP BY CASE WHEN Salary >= 90000 THEN 'High'
              WHEN Salary >= 70000 THEN 'Medium'
              ELSE 'Low' END;

SELECT Raw,
       CASE WHEN UPPER(TRIM(Raw)) IN ('IN', 'IND', 'INDIA') THEN 'India'
            WHEN UPPER(TRIM(Raw)) IN ('US', 'USA', 'UNITED STATES') THEN 'USA'
            ELSE 'Other' END AS CleanCountry
FROM (VALUES ('india'), (' IND'), ('US'), ('United States'), ('Nepal')) AS t(Raw);
```

## Practice

1. Count male and female employees per department in two columns.
2. Show total sales per sales person with one column per quarter.
3. Group products into price bands and show the count and average price of each band.
4. Calculate the percentage of delivered orders with one query.

---

[⬅ Day 059](../Day-059-CASE-Statement-Conditional-Logic/README.md) · [🏠 Home](../README.md) · [Day 061 ➡](../Day-061-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX/README.md)
