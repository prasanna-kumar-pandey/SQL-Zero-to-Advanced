# Day 091 · Index Types: Unique, Composite, Covering, Filtered and Columnstore

_Performance Optimization_

## More index options
| Type | What | Example |
|------|------|---------|
| **Unique** | no duplicate keys (also enforces a rule) | `CREATE UNIQUE INDEX UX_Customers_Email ON Customers(Email)` |
| **Composite** | several key columns; order matters (leftmost first) | `(OrderStatus, OrderDate)` helps filters on Status, or Status + Date, **not** Date alone |
| **Covering / INCLUDE** | extra columns stored in the leaf so the query never touches the table | `ON Orders(CustomerID) INCLUDE (Sales, OrderDate)` |
| **Filtered** | only some rows | `ON Orders(OrderDate) WHERE OrderStatus = 'Pending'` |
| **Columnstore** | stores data **by column**, compressed: very fast aggregations over millions of rows (analytics, data warehouses) | `CREATE CLUSTERED COLUMNSTORE INDEX CCI_Sales ON FactSales` |
| **Full-text** | word searches in long text | `CONTAINS(Description, 'battery')` |

## Rowstore vs columnstore
| Rowstore (normal) | Columnstore |
|-------------------|-------------|
| reads whole rows | reads only the needed columns |
| best for OLTP: find/update few rows | best for OLAP: scan & aggregate many rows |
| little compression | high compression |

## Composite index column order
Put the column used with `=` first, then the one used for ranges/sorting. Put the most selective column first when both are equality filters.

## Examples

### Example 1: Unique and composite indexes  ([`example_1.sql`](example_1.sql))

```sql
CREATE UNIQUE INDEX UX_Products_Name ON Products (ProductName);
-- INSERT INTO Products VALUES (109, 'Laptop', 'Electronics', 50000);   -- would fail: duplicate name

CREATE INDEX IX_Customers_Country_Score ON Customers (Country, Score);
SELECT FirstName, Score FROM Customers WHERE Country = 'India' AND Score > 600;   -- uses both columns
SELECT FirstName FROM Customers WHERE Country = 'USA';                            -- uses the first column

DROP INDEX UX_Products_Name;
DROP INDEX IX_Customers_Country_Score;
```

### Example 2: Covering and filtered indexes  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only] INCLUDE and WHERE in an index
CREATE NONCLUSTERED INDEX IX_Orders_Customer_Covering
    ON Orders (CustomerID) INCLUDE (OrderDate, Sales);
SELECT OrderDate, Sales FROM Orders WHERE CustomerID = 1;      -- answered from the index alone

CREATE NONCLUSTERED INDEX IX_Orders_OpenOnly
    ON Orders (OrderDate) WHERE OrderStatus IN ('Pending', 'Shipped');
SELECT OrderID FROM Orders WHERE OrderStatus = 'Pending' AND OrderDate >= '2025-04-01';

DROP INDEX IX_Orders_Customer_Covering ON Orders;
DROP INDEX IX_Orders_OpenOnly ON Orders;
```

### Example 3: A columnstore index for analytics  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
SELECT * INTO Demo_FactSales FROM Orders;
CREATE CLUSTERED COLUMNSTORE INDEX CCI_Demo_FactSales ON Demo_FactSales;
SELECT YEAR(OrderDate) AS Yr, ProductID, SUM(Sales) AS Sales     -- scans only 3 columns
FROM Demo_FactSales
GROUP BY YEAR(OrderDate), ProductID;
DROP TABLE Demo_FactSales;
```

## Practice

1. Which index helps `WHERE OrderDate >= '2025-05-01' ORDER BY OrderDate`?
2. Does an index on (Country, Score) help `WHERE Score > 800` alone? Why not?
3. Create a covering index for `SELECT FirstName, Score FROM Customers WHERE Country = 'India'`.
4. When would you choose a columnstore index?

---

[⬅ Day 090](../Day-090-Indexes-Basics-Heap-Clustered-and-Non-Clustered/README.md) · [🏠 Home](../README.md) · [Day 092 ➡](../Day-092-Index-Management-Usage-Missing-Indexes-and-Fragmentation/README.md)
