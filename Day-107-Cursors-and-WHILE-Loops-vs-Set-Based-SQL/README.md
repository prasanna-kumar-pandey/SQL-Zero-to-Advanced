# Day 107 · Cursors and WHILE Loops vs. Set-Based SQL

_Beyond the Basics_

## Thinking in sets
SQL is designed to work on **whole sets of rows at once**: `UPDATE ... WHERE` changes thousands of rows in one statement. Procedural languages work **row by row**. T-SQL also has row-by-row tools: **WHILE loops** and **cursors**. They are slower ("RBAR" — row by agonizing row) and should be your last choice.

## WHILE loop
```sql
DECLARE @i INT = 1;
WHILE @i <= 5
BEGIN
    PRINT @i;
    SET @i += 1;
END;
```
`BREAK` leaves the loop, `CONTINUE` jumps to the next round.

## Cursor life cycle
1. `DECLARE cur CURSOR LOCAL FAST_FORWARD FOR SELECT ...`
2. `OPEN cur`
3. `FETCH NEXT FROM cur INTO @a, @b` and loop `WHILE @@FETCH_STATUS = 0`
4. `CLOSE cur` and `DEALLOCATE cur`

`LOCAL FAST_FORWARD` (read-only, forward-only) is the cheapest kind. Other options: `STATIC`, `KEYSET`, `DYNAMIC`, `SCROLL`.

## When a loop is fine
- Running a **stored procedure for each row** (e.g. send one email per customer, rebuild each index).
- **Administrative tasks** over databases or tables (dynamic SQL per object).
- Processing **very large changes in batches** (delete 10,000 rows at a time to keep the log small and avoid long locks).

For calculations (running totals, ranks, totals per group) always use set-based SQL: window functions, GROUP BY, joins.

## Examples

### Example 1: A WHILE loop: batches and a number series  ([`example_1.sql`](example_1.sql))

```sql
-- [SQL Server only]
USE ShopDB;
GO
-- Print a small multiplication table
DECLARE @n INT = 1;
WHILE @n <= 5
BEGIN
    PRINT CONCAT('7 x ', @n, ' = ', 7 * @n);
    SET @n += 1;
END;
GO
-- Delete old log rows in batches of 1000 (keeps transactions short)
CREATE TABLE #big_log (id INT IDENTITY PRIMARY KEY, logged_at DATETIME2);
INSERT INTO #big_log (logged_at)
SELECT TOP (5000) DATEADD(minute, -ROW_NUMBER() OVER (ORDER BY (SELECT NULL)), SYSDATETIME())
FROM sys.all_objects AS a CROSS JOIN sys.all_objects AS b;

DECLARE @deleted INT = 1;
WHILE @deleted > 0
BEGIN
    DELETE TOP (1000) FROM #big_log WHERE logged_at < DATEADD(hour, -24, SYSDATETIME());
    SET @deleted = @@ROWCOUNT;
    PRINT CONCAT('Deleted ', @deleted, ' rows');
END;
DROP TABLE #big_log;
```

### Example 2: A cursor, step by step  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
USE ShopDB;
GO
-- One message per country with its number of customers
DECLARE @country VARCHAR(50), @customers INT;

DECLARE country_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT Country, COUNT(*) FROM Customers GROUP BY Country ORDER BY Country;

OPEN country_cursor;
FETCH NEXT FROM country_cursor INTO @country, @customers;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT CONCAT(@country, ': ', @customers, ' customer(s)');
    -- here you could EXEC a procedure for this country
    FETCH NEXT FROM country_cursor INTO @country, @customers;
END;

CLOSE country_cursor;
DEALLOCATE country_cursor;
```

### Example 3: The same job row by row and set-based  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
USE ShopDB;
GO
-- Task: give every Delivered order a running total per customer in a new table
DROP TABLE IF EXISTS #rt_cursor;
CREATE TABLE #rt_cursor (OrderID INT, CustomerID INT, Sales INT, RunningTotal INT);

-- Row by row with a cursor (slow, long, easy to get wrong)
DECLARE @oid INT, @cid INT, @sales INT, @prev_cid INT = -1, @total INT = 0;
DECLARE c CURSOR LOCAL FAST_FORWARD FOR
    SELECT OrderID, CustomerID, Sales FROM Orders WHERE OrderStatus = 'Delivered' ORDER BY CustomerID, OrderDate, OrderID;
OPEN c;
FETCH NEXT FROM c INTO @oid, @cid, @sales;
WHILE @@FETCH_STATUS = 0
BEGIN
    IF @cid <> @prev_cid SET @total = 0;
    SET @total += @sales;
    INSERT INTO #rt_cursor VALUES (@oid, @cid, @sales, @total);
    SET @prev_cid = @cid;
    FETCH NEXT FROM c INTO @oid, @cid, @sales;
END;
CLOSE c; DEALLOCATE c;

-- Set-based: one statement, same result
SELECT OrderID, CustomerID, Sales,
       SUM(Sales) OVER (PARTITION BY CustomerID ORDER BY OrderDate, OrderID ROWS UNBOUNDED PRECEDING) AS RunningTotal
FROM Orders
WHERE OrderStatus = 'Delivered'
EXCEPT
SELECT * FROM #rt_cursor;           -- returns no rows: both methods agree
DROP TABLE #rt_cursor;
```

## Practice

1. With a WHILE loop, insert the dates of February 2025 into a table variable; then do it without a loop using a recursive CTE.
2. Write a cursor that prints each employee's name and the number of orders they sold.
3. Rewrite exercise 2 as one set-based query.
4. Why is `LOCAL FAST_FORWARD` usually the best cursor option?
5. Give one real task where a loop is the right choice and explain why.

---

[⬅ Day 106](../Day-106-JSON-in-SQL-Reading-Querying-and-Producing-JSON/README.md) · [🏠 Home](../README.md)
