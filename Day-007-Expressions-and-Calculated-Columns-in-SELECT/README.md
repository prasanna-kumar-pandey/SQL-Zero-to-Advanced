# Day 007 · Expressions and Calculated Columns in SELECT

_Query Data (SELECT)_

## Calculating new columns
The SELECT list can contain **expressions**, not just column names:
| Expression | Meaning |
|------------|---------|
| `Price * 1.18` | price with 18% GST |
| `Sales / Quantity` | unit price |
| `Salary * 12` | yearly salary |
| `CONCAT(FirstName, ' ', LastName)` | full name (string functions: Day 48) |
| `YEAR(OrderDate)` | year part (date functions: Day 53) |

Arithmetic operators: `+  -  *  /  %` (modulo, remainder).

## Integer division
In SQL Server, **int / int gives an int** (the fraction is cut off): `7 / 2 = 3`. To keep decimals, make one side decimal: `7 / 2.0 = 3.5`, or `CAST(7 AS DECIMAL(10,2)) / 2`.

> MySQL: `7 / 2 = 3.5` and `7 DIV 2 = 3`. PostgreSQL behaves like SQL Server (`7 / 2 = 3`).

## NULL in calculations
Any arithmetic with NULL gives **NULL**: `Score + 10` is NULL for customers with no score. (Handling NULLs: Day 56.)

## Examples

### Example 1: Calculated columns  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    ProductName,
    Price,
    Price * 1.18          AS PriceWithGST,
    Price * 0.90          AS PriceAfter10PctOff,
    Price - 1000          AS PriceMinus1000
FROM Products;
```

### Example 2: Unit price and integer division  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    OrderID,
    Sales,
    Quantity,
    Sales / Quantity              AS UnitPrice,
    Sales % 1000                  AS RemainderOf1000
FROM Orders;

SELECT 7 / 2 AS IntDivision, 7 / 2.0 AS DecimalDivision, 7 % 2 AS Remainder;
```

### Example 3: NULL spreads through calculations  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    FirstName,
    Score,
    Score + 100        AS ScorePlus100,       -- NULL stays NULL
    Score * 2          AS DoubleScore
FROM Customers;
```

## Practice

1. Show each employee's monthly salary and yearly salary (`Salary * 12`).
2. Show each order's Sales and the Sales with 5% delivery charge added.
3. What is `17 / 5`, `17 / 5.0` and `17 % 5` in SQL Server?
4. Why is `Score + 100` NULL for Rahul?

---

[⬅ Day 006](../Day-006-SELECT-and-FROM-Choosing-Columns-and-Aliases/README.md) · [🏠 Home](../README.md) · [Day 008 ➡](../Day-008-WHERE-Filtering-Rows/README.md)
