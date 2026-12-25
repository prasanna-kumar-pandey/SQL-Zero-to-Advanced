-- Day 046 · INTERSECT and Set Operator Use Cases — A small data-quality report with all four operators
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT 'In both tables' AS Check_, COUNT(*) AS Orders FROM (
    SELECT OrderID FROM Orders INTERSECT SELECT OrderID FROM OrdersArchive) AS a
UNION ALL
SELECT 'Only current', COUNT(*) FROM (
    SELECT OrderID FROM Orders EXCEPT SELECT OrderID FROM OrdersArchive) AS b
UNION ALL
SELECT 'Only archive', COUNT(*) FROM (
    SELECT OrderID FROM OrdersArchive EXCEPT SELECT OrderID FROM Orders) AS c
UNION ALL
SELECT 'All unique', COUNT(*) FROM (
    SELECT OrderID FROM Orders UNION SELECT OrderID FROM OrdersArchive) AS d;
