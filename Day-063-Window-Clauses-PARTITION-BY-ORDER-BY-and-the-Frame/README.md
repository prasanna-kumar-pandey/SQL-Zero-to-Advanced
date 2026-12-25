# Day 063 · Window Clauses: PARTITION BY, ORDER BY and the Frame

_Aggregation & Analytical Functions_

## PARTITION BY
Splits the rows into **windows** (groups). The function restarts for each window. Several columns allowed: `PARTITION BY Country, City`.

## ORDER BY inside OVER
Orders the rows **within** each window. It is:
- **required** for ranking (`ROW_NUMBER`, `RANK` …) and value functions (`LAG`, `LEAD` …)
- **optional** for aggregates, but it changes them: `SUM(x) OVER (ORDER BY d)` becomes a **running total**.

## The frame
Which rows around the current row are included:
```sql
ROWS BETWEEN <start> AND <end>
  start/end: UNBOUNDED PRECEDING | n PRECEDING | CURRENT ROW | n FOLLOWING | UNBOUNDED FOLLOWING
```
| Frame | Meaning |
|-------|---------|
| `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` | from the first row to this one (running) |
| `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW` | this and the 2 before (3-row moving window) |
| `ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING` | centred window |
| `ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING` | from here to the end |

**Default frame**: with ORDER BY and no frame, it is `RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW` (rows with equal ORDER BY values are included together). Write `ROWS ...` explicitly when you mean rows.
A frame needs ORDER BY.

## Examples

### Example 1: PARTITION BY one and two columns  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, CustomerID, OrderStatus, Sales,
    SUM(Sales) OVER (PARTITION BY CustomerID)                AS CustomerTotal,
    SUM(Sales) OVER (PARTITION BY CustomerID, OrderStatus)   AS CustomerStatusTotal
FROM Orders
ORDER BY CustomerID, OrderStatus;
```

### Example 2: ORDER BY turns a total into a running total  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID, OrderDate, Sales,
    SUM(Sales) OVER (ORDER BY OrderDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal,
    SUM(Sales) OVER (ORDER BY OrderDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)         AS Last3Orders
FROM Orders
ORDER BY OrderDate;
```

### Example 3: ROWS vs the default RANGE frame  ([`example_3.sql`](example_3.sql))

```sql
-- Three orders have the same Sales (55,000) and two have 25,000: ties in the ORDER BY column
SELECT
    OrderID, Sales,
    SUM(Sales) OVER (ORDER BY Sales)                                            AS DefaultRange,
    SUM(Sales) OVER (ORDER BY Sales ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RowsFrame
FROM Orders
ORDER BY Sales;
-- Rows with equal Sales get the same DefaultRange value
```

## Practice

1. Running total of sales per customer (PARTITION BY CustomerID ORDER BY OrderDate).
2. A centred 3-order moving sum of sales.
3. Explain the difference between the two columns of example 3 for the three 55,000 orders.
4. What happens if you write `ROWS BETWEEN ...` without ORDER BY?

---

[⬅ Day 062](../Day-062-Window-Functions-Basics-OVER-and-Why-We-Need-Them/README.md) · [🏠 Home](../README.md) · [Day 064 ➡](../Day-064-Window-Aggregate-Functions-COUNT/README.md)
