# Day 073 · Window Value Functions: FIRST_VALUE and LAST_VALUE

_Aggregation & Analytical Functions_

## FIRST_VALUE and LAST_VALUE
Return the value of the **first** or **last** row of the window frame.
```sql
FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales)    -- lowest sale of the product
```

## The LAST_VALUE trap
With ORDER BY, the default frame ends at the **current row**, so `LAST_VALUE` just returns the current row's value! Extend the frame:
```sql
LAST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales
                        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
```
A simpler trick: `FIRST_VALUE` with the opposite sort order (`ORDER BY Sales DESC`) gives the last value.

## Use cases
- Compare each row with the first/last of its group: price difference to the cheapest product of the category, first and latest order of a customer.
- Opening and closing values of a period (first and last meter reading of the month, opening and closing stock price).

## Examples

### Example 1: Lowest and highest sale per product  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    OrderID, ProductID, Sales,
    FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales)  AS LowestSale,
    LAST_VALUE(Sales)  OVER (PARTITION BY ProductID ORDER BY Sales
                             ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS HighestSale,
    FIRST_VALUE(Sales) OVER (PARTITION BY ProductID ORDER BY Sales DESC) AS HighestSaleTrick
FROM Orders
ORDER BY ProductID, Sales;
```

### Example 2: The LAST_VALUE trap shown  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID, OrderDate, Sales,
    LAST_VALUE(Sales) OVER (ORDER BY OrderDate)                       AS WrongLast,   -- = current row
    LAST_VALUE(Sales) OVER (ORDER BY OrderDate
                            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS RightLast
FROM Orders
ORDER BY OrderDate;
```

### Example 3: First and latest order of each customer and the gap to the cheapest product  ([`example_3.sql`](example_3.sql))

```sql
SELECT DISTINCT
    CustomerID,
    FIRST_VALUE(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate)       AS FirstOrder,
    FIRST_VALUE(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate DESC)  AS LatestOrder
FROM Orders
ORDER BY CustomerID;

SELECT ProductName, Category, Price,
       Price - FIRST_VALUE(Price) OVER (PARTITION BY Category ORDER BY Price) AS AboveCheapestInCategory
FROM Products;
```

## Practice

1. Each employee's salary minus the lowest salary in their department.
2. The first product each customer bought.
3. Fix a query that uses LAST_VALUE without a frame.
4. Show each month's first and last order IDs.

---

[⬅ Day 072](../Day-072-Window-Value-Functions-LAG-and-LEAD/README.md) · [🏠 Home](../README.md) · [Day 074 ➡](../Day-074-Subqueries-Basics-Types-and-Where-They-Go/README.md)
