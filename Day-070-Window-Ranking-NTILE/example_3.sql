-- Day 070 · Window Ranking: NTILE — Splitting a table into chunks for batch processing
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT Chunk, COUNT(*) AS RowsInChunk, MIN(OrderID) AS FromID, MAX(OrderID) AS ToID
FROM (
    SELECT OrderID, NTILE(4) OVER (ORDER BY OrderID) AS Chunk
    FROM Orders
) AS t
GROUP BY Chunk
ORDER BY Chunk;
