-- Day 107 · Cursors and WHILE Loops vs. Set-Based SQL — The same job row by row and set-based
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
