# Day 033 · Combining Data: Joins vs Set Operators

_Combining Data_

## Two ways to combine tables
| | **JOIN** | **SET operator** |
|--|----------|------------------|
| Combines | **columns** (side by side) | **rows** (one under another) |
| Needs | a **key** that links the tables | the **same number of columns** with compatible types |
| Picture | Customers ⟷ Orders → wider rows | Orders + OrdersArchive → more rows |
| Keywords | `INNER/LEFT/RIGHT/FULL/CROSS JOIN` | `UNION`, `UNION ALL`, `EXCEPT`, `INTERSECT` |

## Why join?
1. **Recombine data** spread over tables: order + customer name + product name.
2. **Enrich** data with extra information (lookup tables).
3. **Check existence**: which customers never ordered? (anti joins)

## Join syntax
```sql
SELECT a.col, b.col
FROM TableA AS a
JOIN_TYPE JOIN TableB AS b
    ON a.KeyColumn = b.KeyColumn;
```
Think of the left table (A, after FROM) and the right table (B, after JOIN). The join type decides what happens to rows **without a match**:
```
 INNER  : only matching rows          A ∩ B
 LEFT   : all of A + matches of B     A
 RIGHT  : all of B + matches of A     B
 FULL   : everything                  A ∪ B
```

## Examples

### Example 1: Without a join the data is in separate tables  ([`example_1.sql`](example_1.sql))

```sql
SELECT OrderID, CustomerID, Sales FROM Orders;
SELECT CustomerID, FirstName FROM Customers;
-- We want the customer's name next to each order -> a join
```

### Example 2: A first join  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    o.OrderID,
    c.FirstName,
    o.Sales
FROM Orders AS o
INNER JOIN Customers AS c
    ON o.CustomerID = c.CustomerID;
```

### Example 3: A first set operation  ([`example_3.sql`](example_3.sql))

```sql
-- Orders of 2025 and old orders, one list (rows stacked)
SELECT OrderID, OrderDate, Sales FROM Orders
UNION ALL
SELECT OrderID, OrderDate, Sales FROM OrdersArchive;
```

## Practice

1. Do you need a join or a set operator to (a) show product names next to orders, (b) list all orders old and new?
2. Which column links Orders and Products? Orders and Employees?
3. Draw A ∩ B, A, B and A ∪ B as Venn diagrams.
4. Why do set operators need the same number of columns?

---

[⬅ Day 032](../Day-032-Complex-Filters-Combining-Everything/README.md) · [🏠 Home](../README.md) · [Day 034 ➡](../Day-034-INNER-JOIN/README.md)
