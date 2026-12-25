# Day 020 · INSERT: Adding Rows

_Data Manipulation (DML)_

## Syntax
```sql
INSERT INTO TableName (Column1, Column2, ...)
VALUES (value1, value2, ...),
       (value1, value2, ...);       -- several rows at once
```
- **Always list the columns**: the statement stays correct even if the table's column order changes.
- Values must match the columns in **number, order and type**.
- Columns you leave out get their **DEFAULT**, or NULL (or an error if NOT NULL without default).
- Text and dates in single quotes; a quote inside text is doubled: `'D''Souza'`.
- `INSERT INTO T VALUES (...)` without a column list must give **every** column in table order: fragile.
- `INSERT INTO T DEFAULT VALUES;` inserts a row of defaults.

Common errors: *"Violation of PRIMARY KEY constraint"* (duplicate ID), *"Cannot insert the value NULL"*, *"String or binary data would be truncated"* (text longer than the column).

## Examples

### Example 1: Insert one row and several rows  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Demo_Cities;
CREATE TABLE Demo_Cities (CityID INT PRIMARY KEY, City VARCHAR(50) NOT NULL, State VARCHAR(50), Population INT);

INSERT INTO Demo_Cities (CityID, City, State, Population)
VALUES (1, 'Kurukshetra', 'Haryana', 964655);

INSERT INTO Demo_Cities (CityID, City, State, Population)
VALUES (2, 'Satna', 'Madhya Pradesh', 2228935),
       (3, 'Pune', 'Maharashtra', 9429408);

SELECT * FROM Demo_Cities;
DROP TABLE Demo_Cities;
```

### Example 2: Leaving columns out: defaults and NULLs  ([`example_2.sql`](example_2.sql))

```sql
DROP TABLE IF EXISTS Demo_Users;
CREATE TABLE Demo_Users (
    UserID   INT PRIMARY KEY,
    Name     VARCHAR(50) NOT NULL,
    Role     VARCHAR(20) DEFAULT 'viewer',
    Phone    VARCHAR(15)
);
INSERT INTO Demo_Users (UserID, Name) VALUES (1, 'Kabir');            -- Role = viewer, Phone = NULL
INSERT INTO Demo_Users (UserID, Name, Role) VALUES (2, 'D''Souza', 'admin');   -- quote doubled
SELECT * FROM Demo_Users;
DROP TABLE Demo_Users;
```

### Example 3: Add a new customer and a new order to ShopDB  ([`example_3.sql`](example_3.sql))

```sql
INSERT INTO Customers (CustomerID, FirstName, LastName, City, Country, Score, JoinDate)
VALUES (11, 'Ishaan', 'Kumar', 'Kurukshetra', 'India', 670, '2025-07-01');

INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, ShipDate, OrderStatus, ShipCity, Quantity, Sales, CreatedAt)
VALUES (1017, 104, 11, 3, '2025-07-02', NULL, 'Pending', 'Kurukshetra', 2, 2400, '2025-07-02 11:00:00');

SELECT * FROM Customers WHERE CustomerID = 11;
SELECT * FROM Orders WHERE OrderID = 1017;
-- (Re-run datasets/ShopDB_sqlserver.sql to get the original data back)
```

## Practice

1. Insert two new products in one statement.
2. Insert a customer without a Score and check that it is NULL.
3. Try to insert a customer with an existing CustomerID. What error appears?
4. Insert the name `O'Brien`.

---

[⬅ Day 019](../Day-019-Schemas-Databases-and-Naming-Objects/README.md) · [🏠 Home](../README.md) · [Day 021 ➡](../Day-021-INSERT-SELECT-and-SELECT-INTO-Copying-Data/README.md)
