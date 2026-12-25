# Day 046 · INTERSECT and Set Operator Use Cases

_Combining Data_

## Rows in both queries
`INTERSECT` returns the **distinct** rows that appear in **both** SELECTs.
```sql
SELECT CustomerID FROM Orders
INTERSECT
SELECT CustomerID FROM OrdersArchive;     -- customers who bought this year AND before
```

## Summary of the four
```
UNION      : A ∪ B (no duplicates)
UNION ALL  : A + B (all rows)
EXCEPT     : A − B
INTERSECT  : A ∩ B
```
| Use case | Operator |
|----------|----------|
| combine similar tables (years, regions) | UNION ALL |
| unique list from several sources | UNION |
| delta detection: new rows | EXCEPT |
| completeness check between two systems | EXCEPT both ways |
| returning customers / items in both lists | INTERSECT |

Precedence: INTERSECT is evaluated before UNION and EXCEPT; use parentheses when mixing them.

## Examples

### Example 1: Returning customers  ([`example_1.sql`](example_1.sql))

```sql
SELECT CustomerID FROM Orders
INTERSECT
SELECT CustomerID FROM OrdersArchive;
```

### Example 2: Names that are both customer and employee names  ([`example_2.sql`](example_2.sql))

```sql
SELECT FirstName FROM Customers
INTERSECT
SELECT FirstName FROM Employees;     -- none in ShopDB

SELECT City FROM Customers
INTERSECT
SELECT ShipCity FROM Orders;
```

### Example 3: A small data-quality report with all four operators  ([`example_3.sql`](example_3.sql))

```sql
SELECT 'In both tables' AS Check_, COUNT(*) AS Orders FROM (
    SELECT OrderID FROM Orders INTERSECT SELECT OrderID FROM OrdersArchive) AS a
UNION ALL
SELECT 'Only current', COUNT(*) FROM (
    SELECT OrderID FROM Orders EXCEPT SELECT OrderID FROM OrdersArchive) AS b
UNION ALL
SELECT 'Only archive', COUNT(*) FROM (
    SELECT OrderID FROM OrdersArchive EXCEPT SELECT OrderID FROM Orders) AS c
UNION ALL
SELECT 'All unique', COUNT(*) FROM (
    SELECT OrderID FROM Orders UNION SELECT OrderID FROM OrdersArchive) AS d;
```

## Practice

1. Products sold both in 2024 (archive) and 2025.
2. Customers who ordered in 2024 but not in 2025.
3. Rewrite example 1 with an INNER JOIN and DISTINCT.
4. Explain the numbers in example 3's report.

---

[⬅ Day 045](../Day-045-EXCEPT/README.md) · [🏠 Home](../README.md) · [Day 047 ➡](../Day-047-Introduction-to-SQL-Functions/README.md)
