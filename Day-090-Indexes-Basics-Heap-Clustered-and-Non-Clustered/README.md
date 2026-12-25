# Day 090 · Indexes Basics: Heap, Clustered and Non-Clustered

_Performance Optimization_

## Why indexes?
Without an index, finding rows means reading the **whole table** (a *table scan*): like searching a book without an index page. An **index** is a separate sorted structure (a **B-tree**) that leads straight to the rows.

## How SQL Server stores a table
- Data lives in **8 KB pages**.
- A table **without** a clustered index is a **heap**: rows in no particular order.
- A **clustered index** sorts and stores the **table itself** by the key. Only **one** per table. A PRIMARY KEY creates one by default.
- A **non-clustered index** is a separate structure: key values + a pointer to the row. Up to 999 per table.

```
Clustered index (by OrderID):           Non-clustered index (by CustomerID):
root -> intermediate -> data pages      root -> leaf: CustomerID + pointer -> data row
          (the rows themselves)
```

| | Clustered | Non-clustered |
|--|-----------|---------------|
| how many | 1 | many |
| contains | the full rows | key + pointer (+ INCLUDE columns) |
| best for | range queries, sorting by the key, the main access path | searching/joining on other columns |
| write cost | reordering on inserts in the middle | each index must be updated on every write |

## The trade-off
Indexes make **reads** faster but **writes** slower and use **space**. Index the columns used in `WHERE`, `JOIN ... ON`, `ORDER BY` and `GROUP BY` of important queries, not every column.

## Examples

### Example 1: Creating indexes  ([`example_1.sql`](example_1.sql))

```sql
-- Non-clustered index for searches by customer
CREATE INDEX IX_Orders_CustomerID ON Orders (CustomerID);

-- Composite index: filter by status, then sort by date
CREATE INDEX IX_Orders_Status_Date ON Orders (OrderStatus, OrderDate);

-- Queries that can use them
SELECT OrderID, Sales FROM Orders WHERE CustomerID = 3;
SELECT OrderID, OrderDate FROM Orders WHERE OrderStatus = 'Delivered' ORDER BY OrderDate;

DROP INDEX IX_Orders_CustomerID;
DROP INDEX IX_Orders_Status_Date;
```

### Example 2: A heap and a clustered index  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] CLUSTERED / NONCLUSTERED keywords and DROP INDEX ... ON
SELECT * INTO Demo_Heap FROM Orders;                         -- SELECT INTO creates a heap
CREATE CLUSTERED INDEX CIX_Demo_OrderDate ON Demo_Heap (OrderDate);   -- now sorted by date
CREATE NONCLUSTERED INDEX IX_Demo_Customer ON Demo_Heap (CustomerID) INCLUDE (Sales);
EXEC sp_helpindex 'Demo_Heap';
DROP INDEX IX_Demo_Customer ON Demo_Heap;
DROP TABLE Demo_Heap;
```

### Example 3: Listing the indexes of ShopDB  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] system catalogue views
SELECT
    t.name AS TableName,
    i.name AS IndexName,
    i.type_desc,
    i.is_primary_key,
    i.is_unique
FROM sys.indexes AS i
JOIN sys.tables  AS t ON i.object_id = t.object_id
ORDER BY t.name, i.index_id;
```

## Practice

1. Which ShopDB tables are heaps and which have a clustered index? Why?
2. Create an index that helps `SELECT * FROM Customers WHERE Country = 'India'`.
3. Why can a table have only one clustered index?
4. Name two costs of adding many indexes.

---

[⬅ Day 089](../Day-089-Security-Logins-Users-Roles-GRANT-and-REVOKE-DCL/README.md) · [🏠 Home](../README.md) · [Day 091 ➡](../Day-091-Index-Types-Unique-Composite-Covering-Filtered-and-Columnstore/README.md)
