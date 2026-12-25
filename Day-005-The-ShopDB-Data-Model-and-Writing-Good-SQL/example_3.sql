-- Day 005 · The ShopDB Data Model and Writing Good SQL — The same query written badly and well
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- Hard to read:
select firstname,country,score from customers where score>500 order by score desc
;
-- Easy to read:
SELECT
    FirstName,
    Country,
    Score
FROM Customers
WHERE Score > 500
ORDER BY Score DESC;
