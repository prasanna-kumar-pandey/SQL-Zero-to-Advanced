-- Day 073 · Window Value Functions: FIRST_VALUE and LAST_VALUE — The LAST_VALUE trap shown
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    OrderID, OrderDate, Sales,
    LAST_VALUE(Sales) OVER (ORDER BY OrderDate)                       AS WrongLast,   -- = current row
    LAST_VALUE(Sales) OVER (ORDER BY OrderDate
                            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS RightLast
FROM Orders
ORDER BY OrderDate;
