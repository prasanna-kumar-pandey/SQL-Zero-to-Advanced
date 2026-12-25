-- Day 040 · CROSS JOIN: Every Combination — A complete product × month grid with zeros
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Every product for every month Jan–Jun, with its sales (0 if none)
SELECT p.ProductName, m.MonthNo, COALESCE(SUM(o.Sales), 0) AS Sales
FROM Products AS p
CROSS JOIN (VALUES (1), (2), (3), (4), (5), (6)) AS m(MonthNo)
LEFT JOIN Orders AS o
    ON o.ProductID = p.ProductID AND MONTH(o.OrderDate) = m.MonthNo
GROUP BY p.ProductName, m.MonthNo
ORDER BY p.ProductName, m.MonthNo;
