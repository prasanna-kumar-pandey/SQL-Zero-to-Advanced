-- Day 096 · SQL Performance Tips (Part 2): Aggregation, Subqueries, DDL and Loading — Loading in batches instead of row by row
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] a WHILE loop moving rows in batches of 5
SELECT * INTO Demo_Source FROM Orders;
SELECT TOP 0 * INTO Demo_Target FROM Orders;
DECLARE @Batch INT = 5, @Moved INT = 1;
WHILE @Moved > 0
BEGIN
    INSERT INTO Demo_Target
    SELECT TOP (@Batch) s.* FROM Demo_Source AS s
    WHERE NOT EXISTS (SELECT 1 FROM Demo_Target AS t WHERE t.OrderID = s.OrderID)
    ORDER BY s.OrderID;
    SET @Moved = @@ROWCOUNT;
END;
SELECT COUNT(*) AS Loaded FROM Demo_Target;
DROP TABLE Demo_Source;
DROP TABLE Demo_Target;
