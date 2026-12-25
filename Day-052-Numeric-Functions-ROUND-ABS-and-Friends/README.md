# Day 052 · Numeric Functions: ROUND, ABS and Friends

_Row-Level Functions_

## The main numeric functions
| Function | Does | Example → result |
|----------|------|------------------|
| `ROUND(x, n)` | rounds to n decimals | `ROUND(3.5167, 2)` → 3.5200 |
| `ROUND(x, -n)` | rounds to tens/hundreds | `ROUND(1234, -2)` → 1200 |
| `ABS(x)` | absolute value | `ABS(-7)` → 7 |
| `CEILING(x)` | next whole number up | `CEILING(4.1)` → 5 |
| `FLOOR(x)` | next whole number down | `FLOOR(4.9)` → 4 |
| `POWER(x, y)` | xʸ | `POWER(2, 10)` → 1024 |
| `SQRT(x)` | square root | `SQRT(144)` → 12 |
| `SQUARE(x)` | x² | |
| `x % y` | remainder | `17 % 5` → 2 |
| `SIGN(x)` | -1, 0, 1 | |
| `PI()`, `EXP`, `LOG`, `LOG10`, `SIN`, `COS` … | maths | |
| `RAND()` | random 0–1 | |

## Notes
- `ROUND` in SQL Server keeps the number of decimals of the type (3.5200). Use `CAST(... AS DECIMAL(10,2))` to show exactly 2 decimals.
- Remember integer division: `AVG` of an INT column returns an INT in SQL Server. Use `AVG(Score * 1.0)` or `AVG(CAST(Score AS DECIMAL(10,2)))` for decimals.
- PostgreSQL: `CEIL`; MySQL: `MOD(x, y)` also works.

## Examples

### Example 1: Rounding in different ways  ([`example_1.sql`](example_1.sql))

```sql
SELECT
    3.5167                AS Value,
    ROUND(3.5167, 2)      AS Round2,
    ROUND(3.5167, 0)      AS Round0,
    ROUND(1234.5, -2)     AS RoundHundreds,
    CEILING(3.1)          AS Up,
    FLOOR(3.9)            AS Down;
```

### Example 2: ABS, POWER, SQRT and modulo  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    ABS(-250)          AS AbsValue,
    POWER(2, 10)       AS TwoPow10,
    SQRT(144)          AS RootOf144,
    17 % 5             AS Remainder,
    CASE WHEN 17 % 2 = 0 THEN 'even' ELSE 'odd' END AS EvenOdd;
```

### Example 3: Numbers in real queries  ([`example_3.sql`](example_3.sql))

```sql
SELECT
    FirstName,
    Salary,
    ROUND(Salary / 12.0, 2)                        AS MonthlySalary,
    ABS(Salary - (SELECT AVG(Salary) FROM Employees)) AS DistanceFromAverage
FROM Employees;

SELECT AVG(Score) AS IntAverage, ROUND(AVG(Score * 1.0), 2) AS DecimalAverage FROM Customers;
```

## Practice

1. Round every product price with GST (18%) to the nearest 10 rupees.
2. How many boxes of 12 are needed for 100 bottles? (CEILING)
3. Show employees whose EmployeeID is even.
4. Compute the average Sales per order with 2 decimals.

---

[⬅ Day 051](../Day-051-More-String-Functions-REVERSE-REPLICATE-STRING-AGG-STRING-SPLIT/README.md) · [🏠 Home](../README.md) · [Day 053 ➡](../Day-053-Date-and-Time-Functions-Getting-Parts-of-a-Date/README.md)
