-- Day 025 · MERGE and Upserts: Insert or Update in One Statement — The same upsert with UPDATE + INSERT (works everywhere)
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
