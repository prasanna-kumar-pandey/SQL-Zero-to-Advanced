# Day 062 · Window Functions Basics: OVER and Why We Need Them

_Aggregation & Analytical Functions_

## The problem with GROUP BY
GROUP BY **collapses** rows: you get totals but lose the details. Window functions calculate an aggregate (or a rank, or a neighbour's value) **for every row, without collapsing**:
```
GROUP BY            → one row per group:      Country | TotalSales
Window function     → every row kept:         OrderID | Country | Sales | TotalSalesOfCountry
```

## Syntax
```sql
function() OVER (
    PARTITION BY ...     -- divide rows into groups (optional)
    ORDER BY ...         -- order inside each group (optional/required depending on the function)
    ROWS BETWEEN ...     -- the frame: which rows around the current row (optional)
)
```
- `SUM(Sales) OVER ()`: total of **all** rows, shown on every row.
- `SUM(Sales) OVER (PARTITION BY ProductID)`: total of the row's product.

## Three families of window functions
| Family | Functions |
|--------|-----------|
| aggregate | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| ranking | `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `CUME_DIST`, `PERCENT_RANK` |
| value (analytic) | `LAG`, `LEAD`, `FIRST_VALUE`, `LAST_VALUE` |

## Rules
- Window functions are allowed only in **SELECT** and **ORDER BY**, not in WHERE / GROUP BY / HAVING (they run after them). To filter on one, use a subquery or CTE.
- You can't nest window functions.
- They can be combined with GROUP BY: the window then works on the grouped rows.

## Examples

### Example 1: GROUP BY vs window function  ([`example_1.sql`](example_1.sql))

```sql
-- GROUP BY: one row per product
SELECT ProductID, SUM(Sales) AS TotalSales
FROM Orders
GROUP BY ProductID;

-- Window: every order kept, with its product's total next to it
SELECT OrderID, ProductID, Sales,
       SUM(Sales) OVER (PARTITION BY ProductID) AS ProductTotal
FROM Orders
ORDER BY ProductID, OrderID;
```

### Example 2: OVER () for the grand total and percentage  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID,
    Sales,
    SUM(Sales) OVER ()                                          AS GrandTotal,
    ROUND(100.0 * Sales / SUM(Sales) OVER (), 2)                AS PctOfTotal
FROM Orders
ORDER BY PctOfTotal DESC;
```

### Example 3: Filtering on a window result needs a subquery  ([`example_3.sql`](example_3.sql))

```sql
-- Orders whose sales are above their product's average
SELECT *
FROM (
    SELECT OrderID, ProductID, Sales,
           AVG(Sales) OVER (PARTITION BY ProductID) AS ProductAvg
    FROM Orders
) AS t
WHERE Sales > ProductAvg;
```

## Practice

1. Show every employee with the total salary of their department.
2. Show every order with the number of orders of the same customer.
3. Why can't `WHERE SUM(Sales) OVER () > 100000` work?
4. Show each product's price and the average price of all products.

---

[⬅ Day 061](../Day-061-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX/README.md) · [🏠 Home](../README.md) · [Day 063 ➡](../Day-063-Window-Clauses-PARTITION-BY-ORDER-BY-and-the-Frame/README.md)
