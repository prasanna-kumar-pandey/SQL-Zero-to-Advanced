# Day 040 · CROSS JOIN: Every Combination

_Combining Data_

## The Cartesian product
`CROSS JOIN` pairs **every row of A with every row of B**: rows = rows(A) × rows(B). There is **no ON clause**.
```sql
SELECT c.FirstName, p.ProductName
FROM Customers AS c
CROSS JOIN Products AS p;      -- 10 × 8 = 80 rows
```
Uses:
- generating all combinations: sizes × colours, products × months (to show zeros later)
- test data
- a calendar of every day × every store

⚠️ A forgotten join condition (`FROM A, B` without WHERE) creates an accidental cross join: millions of rows from two small tables.

## Examples

### Example 1: All customer–product combinations  ([`example_1.sql`](example_1.sql))

```sql
SELECT c.FirstName, p.ProductName
FROM Customers AS c
CROSS JOIN Products AS p
ORDER BY c.FirstName, p.ProductName;
```

### Example 2: Generating combinations from small lists  ([`example_2.sql`](example_2.sql))

```sql
SELECT s.Size, col.Colour
FROM (VALUES ('S'), ('M'), ('L')) AS s(Size)
CROSS JOIN (VALUES ('Red'), ('Blue')) AS col(Colour);
```

### Example 3: A complete product × month grid with zeros  ([`example_3.sql`](example_3.sql))

```sql
-- Every product for every month Jan–Jun, with its sales (0 if none)
SELECT p.ProductName, m.MonthNo, COALESCE(SUM(o.Sales), 0) AS Sales
FROM Products AS p
CROSS JOIN (VALUES (1), (2), (3), (4), (5), (6)) AS m(MonthNo)
LEFT JOIN Orders AS o
    ON o.ProductID = p.ProductID AND MONTH(o.OrderDate) = m.MonthNo
GROUP BY p.ProductName, m.MonthNo
ORDER BY p.ProductName, m.MonthNo;
```

## Practice

1. How many rows does `Employees CROSS JOIN Products` return? Check.
2. Build all pairings of departments for a tournament (each department vs each other).
3. Make a grid of every sales person × every month with their sales.
4. Why is an accidental cross join dangerous?

---

[⬅ Day 039](../Day-039-RIGHT-ANTI-JOIN-and-FULL-ANTI-JOIN/README.md) · [🏠 Home](../README.md) · [Day 041 ➡](../Day-041-SELF-JOIN-A-Table-Joined-to-Itself/README.md)
