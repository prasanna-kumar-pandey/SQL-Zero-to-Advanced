# Day 005 · The ShopDB Data Model and Writing Good SQL

_Introduction_

## The tables and how they connect
```
                 ┌──────────────┐
                 │  Customers   │ PK CustomerID
                 └──────┬───────┘
                        │ 1
                        │
                        │ many
┌──────────────┐  many ┌┴─────────────┐ many    1 ┌──────────────┐
│  Employees   ├───────┤    Orders    ├───────────┤   Products   │
│ PK EmployeeID│ 1     │ PK OrderID   │           │ PK ProductID │
│ FK ManagerID │       │ FK CustomerID│           └──────────────┘
└──────────────┘       │ FK ProductID │
  (ManagerID →         │ FK SalesPersonID → Employees.EmployeeID
   EmployeeID)         └──────────────┘
                       OrdersArchive: same columns as Orders (older data)
```
| Relationship | Meaning |
|--------------|---------|
| Customers 1 — many Orders | a customer can place many orders; Customer 10 (Lukas) has none |
| Products 1 — many Orders | Product 106 (Study Table) was never ordered |
| Employees 1 — many Orders | the sales person; Employees 1, 5, 6, 7, 8 sold nothing |
| Employees 1 — many Employees | each employee's manager is another employee |

## Writing readable SQL (style guide used in this course)
1. **Keywords in CAPITALS**, names as in the table: `SELECT FirstName FROM Customers`.
2. **One clause per line**, indent the column list.
3. **Meaningful aliases**: `AS TotalSales`, not `AS x`.
4. **End with `;`**.
5. **Comment** the *why*, not the obvious.
6. Prefer listing columns over `SELECT *` in real work.
7. Use the table name or a short alias before columns once two tables are involved: `o.Sales`, `c.FirstName`.

## Examples

### Example 1: Look at every table once  ([`example_1.sql`](example_1.sql))

```sql
SELECT * FROM Customers;
SELECT * FROM Employees;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrdersArchive;
```

### Example 2: Find the "special" rows that later lessons use  ([`example_2.sql`](example_2.sql))

```sql
-- A customer with no orders (Lukas, ID 10): his ID never appears in Orders
SELECT DISTINCT CustomerID FROM Orders ORDER BY CustomerID;
-- A product never sold (Study Table, ID 106)
SELECT DISTINCT ProductID FROM Orders ORDER BY ProductID;
-- Who is whose manager? (EmployeeID with ManagerID)
SELECT EmployeeID, FirstName, ManagerID FROM Employees;
```

### Example 3: The same query written badly and well  ([`example_3.sql`](example_3.sql))

```sql
-- Hard to read:
select firstname,country,score from customers where score>500 order by score desc
;
-- Easy to read:
SELECT
    FirstName,
    Country,
    Score
FROM Customers
WHERE Score > 500
ORDER BY Score DESC;
```

## Practice

1. Which customers have no orders? Which products were never sold? Check by eye using example 2.
2. Who is the manager of Vikram (EmployeeID 3)? And who is that person's manager?
3. Rewrite this query in good style: `select productname,price from products where price>10000`.
4. Draw the ShopDB diagram on paper from memory.

---

[⬅ Day 004](../Day-004-Setup-Install-SQL-Server-and-SSMS-and-Create-ShopDB/README.md) · [🏠 Home](../README.md) · [Day 006 ➡](../Day-006-SELECT-and-FROM-Choosing-Columns-and-Aliases/README.md)
