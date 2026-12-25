# Day 026 · Comparison Operators

_Filtering Data_

## The six comparison operators
| Operator | Meaning | Example |
|----------|---------|---------|
| `=` | equal | `Country = 'India'` |
| `<>` or `!=` | not equal | `OrderStatus <> 'Cancelled'` |
| `>` | greater than | `Score > 500` |
| `>=` | greater than or equal | `Price >= 10000` |
| `<` | less than | `Salary < 70000` |
| `<=` | less than or equal | `Quantity <= 2` |

- `<>` is the SQL standard; `!=` also works in SQL Server, MySQL and PostgreSQL.
- They work on numbers, **text** (alphabetical: `FirstName < 'M'` = names before M) and **dates** (`OrderDate < '2025-03-01'` = earlier dates).
- You can compare two columns: `ShipDate > OrderDate`, or expressions: `Sales / Quantity > 10000`.
- **Comparing with NULL never gives TRUE**: `Score = NULL` and `Score <> NULL` both match nothing. Use `IS NULL` (Day 31).

## Examples

### Example 1: Equal and not equal  ([`example_1.sql`](example_1.sql))

```sql
SELECT FirstName, Country FROM Customers WHERE Country = 'Germany';
SELECT OrderID, OrderStatus FROM Orders WHERE OrderStatus <> 'Delivered';
SELECT OrderID, OrderStatus FROM Orders WHERE OrderStatus != 'Delivered';   -- same result
```

### Example 2: Greater and less than with numbers, text and dates  ([`example_2.sql`](example_2.sql))

```sql
SELECT ProductName, Price FROM Products WHERE Price >= 12000;
SELECT FirstName FROM Customers WHERE FirstName < 'L' ORDER BY FirstName;   -- names A..K
SELECT OrderID, OrderDate FROM Orders WHERE OrderDate < '2025-02-01';
```

### Example 3: Comparing two columns  ([`example_3.sql`](example_3.sql))

```sql
-- Orders that took more than 5 days to ship
SELECT OrderID, OrderDate, ShipDate
FROM Orders
WHERE ShipDate > DATEADD(day, 5, OrderDate);

-- Orders where the unit price is above 20,000
SELECT OrderID, Sales, Quantity
FROM Orders
WHERE Sales > 20000 * Quantity;
```

## Practice

1. Employees earning at least 80,000.
2. Customers whose score is not 900.
3. Orders placed on 2025-04-15.
4. Products whose name comes after 'S' alphabetically.

---

[⬅ Day 025](../Day-025-MERGE-and-Upserts-Insert-or-Update-in-One-Statement/README.md) · [🏠 Home](../README.md) · [Day 027 ➡](../Day-027-Logical-Operators-AND-OR-NOT/README.md)
