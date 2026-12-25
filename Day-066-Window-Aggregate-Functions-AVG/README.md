# Day 066 · Window Aggregate Functions: AVG

_Aggregation & Analytical Functions_

## AVG() OVER
| Pattern | Use |
|---------|-----|
| `AVG(x) OVER ()` | compare each row with the overall average |
| `AVG(x) OVER (PARTITION BY g)` | compare with the group average |
| `AVG(x) OVER (ORDER BY d ROWS BETWEEN n PRECEDING AND CURRENT ROW)` | **moving average** (smooths noisy data) |
| `AVG(x) OVER (ORDER BY d ROWS UNBOUNDED PRECEDING)` | running average |

- NULLs are ignored. To count them as 0: `AVG(COALESCE(x, 0)) OVER (...)`.
- Use `x * 1.0` for decimal averages of INT columns.
- **Moving averages** are used for sales trends, stock prices, sensor and meter readings, load forecasting.

## Examples

### Example 1: Above or below the average  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    FirstName, Department, Salary,
    AVG(Salary) OVER ()                         AS CompanyAvg,
    AVG(Salary) OVER (PARTITION BY Department)  AS DeptAvg,
    CASE WHEN Salary > AVG(Salary) OVER (PARTITION BY Department) THEN 'above' ELSE 'not above' END AS VsDept
FROM Employees
ORDER BY Department, Salary DESC;
```

### Example 2: A 3-order moving average  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID, OrderDate, Sales,
    AVG(Sales * 1.0) OVER (ORDER BY OrderDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MovingAvg3
FROM Orders
ORDER BY OrderDate;
```

### Example 3: Average order value per customer, and NULLs as zero  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    OrderID, CustomerID, Sales,
    AVG(Sales * 1.0) OVER (PARTITION BY CustomerID) AS CustomerAvgOrder
FROM Orders
ORDER BY CustomerID;

SELECT FirstName, Score,
       AVG(Score * 1.0) OVER ()               AS AvgIgnoringNull,
       AVG(COALESCE(Score, 0) * 1.0) OVER ()  AS AvgNullAsZero
FROM Customers;
```

## Practice

1. Products priced above the average of their category.
2. A 2-order moving average of sales per customer.
3. Running average salary by EmployeeID order.
4. When would you NOT want NULL treated as zero in an average?

---

[⬅ Day 065](../Day-065-Window-Aggregate-Functions-SUM/README.md) · [🏠 Home](../README.md) · [Day 067 ➡](../Day-067-Window-Aggregate-Functions-MIN-and-MAX/README.md)
