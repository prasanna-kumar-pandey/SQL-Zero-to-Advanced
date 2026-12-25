# Day 025 · MERGE and Upserts: Insert or Update in One Statement

_Data Manipulation (DML)_

## The problem
Loading new data into a table, each incoming row is either **new** (INSERT it) or **already there** (UPDATE it). Sometimes rows missing from the source must be **deleted**. Doing this in one statement is called an **upsert** (update + insert).

## MERGE (SQL Server, Oracle, PostgreSQL 15+)
```sql
MERGE INTO Target AS t
USING Source AS s
    ON t.ID = s.ID
WHEN MATCHED THEN
    UPDATE SET t.Price = s.Price
WHEN NOT MATCHED BY TARGET THEN
    INSERT (ID, Name, Price) VALUES (s.ID, s.Name, s.Price)
WHEN NOT MATCHED BY SOURCE THEN      -- SQL Server only
    DELETE;
```
- The statement must end with `;`.
- `OUTPUT $action, inserted.*, deleted.*` shows what happened to each row.
- Each target row may match **at most one** source row, otherwise MERGE fails.

## Alternatives
- Two statements: `UPDATE ... FROM` for existing rows, then `INSERT ... SELECT ... WHERE NOT EXISTS`.
- MySQL: `INSERT ... ON DUPLICATE KEY UPDATE`; PostgreSQL: `INSERT ... ON CONFLICT (id) DO UPDATE`.

## Examples

### Example 1: A price-list upsert with MERGE  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS Demo_PriceList;
DROP TABLE IF EXISTS Demo_NewPrices;
SELECT ProductID, ProductName, Price INTO Demo_PriceList FROM Products;
CREATE TABLE Demo_NewPrices (ProductID INT, ProductName VARCHAR(50), Price INT);
INSERT INTO Demo_NewPrices VALUES
    (101, 'Laptop', 52000),          -- existing: price changes
    (103, 'Headphones', 2300),       -- existing: price changes
    (109, 'Power Bank', 1800);       -- new product

MERGE INTO Demo_PriceList AS t
USING Demo_NewPrices AS s
    ON t.ProductID = s.ProductID
WHEN MATCHED THEN
    UPDATE SET Price = s.Price
WHEN NOT MATCHED THEN
    INSERT (ProductID, ProductName, Price) VALUES (s.ProductID, s.ProductName, s.Price);

SELECT * FROM Demo_PriceList ORDER BY ProductID;
DROP TABLE Demo_PriceList;
DROP TABLE Demo_NewPrices;
```

### Example 2: The same upsert with UPDATE + INSERT (works everywhere)  ([`example_2.sql`](example_2.sql))

```sql
DROP TABLE IF EXISTS Demo_PriceList;
DROP TABLE IF EXISTS Demo_NewPrices;
SELECT ProductID, ProductName, Price INTO Demo_PriceList FROM Products;
CREATE TABLE Demo_NewPrices (ProductID INT, ProductName VARCHAR(50), Price INT);
INSERT INTO Demo_NewPrices VALUES (101, 'Laptop', 52000), (109, 'Power Bank', 1800);

UPDATE Demo_PriceList
SET Price = (SELECT s.Price FROM Demo_NewPrices AS s WHERE s.ProductID = Demo_PriceList.ProductID)
WHERE ProductID IN (SELECT ProductID FROM Demo_NewPrices);

INSERT INTO Demo_PriceList (ProductID, ProductName, Price)
SELECT s.ProductID, s.ProductName, s.Price
FROM Demo_NewPrices AS s
WHERE NOT EXISTS (SELECT 1 FROM Demo_PriceList AS t WHERE t.ProductID = s.ProductID);

SELECT * FROM Demo_PriceList ORDER BY ProductID;
DROP TABLE Demo_PriceList;
DROP TABLE Demo_NewPrices;
```

### Example 3: MERGE with delete and OUTPUT  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only] WHEN NOT MATCHED BY SOURCE and OUTPUT
DROP TABLE IF EXISTS Demo_Stock;
DROP TABLE IF EXISTS Demo_StockFeed;
CREATE TABLE Demo_Stock (ItemID INT PRIMARY KEY, Qty INT);
CREATE TABLE Demo_StockFeed (ItemID INT PRIMARY KEY, Qty INT);
INSERT INTO Demo_Stock VALUES (1, 10), (2, 5), (3, 7);
INSERT INTO Demo_StockFeed VALUES (1, 12), (4, 20);

MERGE INTO Demo_Stock AS t
USING Demo_StockFeed AS s ON t.ItemID = s.ItemID
WHEN MATCHED THEN UPDATE SET t.Qty = s.Qty
WHEN NOT MATCHED BY TARGET THEN INSERT (ItemID, Qty) VALUES (s.ItemID, s.Qty)
WHEN NOT MATCHED BY SOURCE THEN DELETE
OUTPUT $action AS Action, inserted.ItemID AS NewID, deleted.ItemID AS OldID;

SELECT * FROM Demo_Stock;
DROP TABLE Demo_Stock;
DROP TABLE Demo_StockFeed;
```

## Practice

1. Use MERGE to load a new customer list: update scores of existing customers, insert new ones.
2. Rewrite your MERGE for PostgreSQL with `INSERT ... ON CONFLICT`.
3. Why must each target row match at most one source row?
4. Add `WHEN NOT MATCHED BY SOURCE THEN DELETE` and explain when that is dangerous.

---

[⬅ Day 024](../Day-024-Transactions-BEGIN-COMMIT-ROLLBACK-and-ACID/README.md) · [🏠 Home](../README.md) · [Day 026 ➡](../Day-026-Comparison-Operators/README.md)
