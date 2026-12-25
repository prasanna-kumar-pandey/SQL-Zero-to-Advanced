-- Day 025 · MERGE and Upserts: Insert or Update in One Statement — A price-list upsert with MERGE
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_PriceList;
DROP TABLE IF EXISTS Demo_NewPrices;
SELECT ProductID, ProductName, Price INTO Demo_PriceList FROM Products;
CREATE TABLE Demo_NewPrices (ProductID INT, ProductName VARCHAR(50), Price INT);
INSERT INTO Demo_NewPrices VALUES
    (101, 'Laptop', 52000),          -- existing: price changes
    (103, 'Headphones', 2300),       -- existing: price changes
    (109, 'Power Bank', 1800);       -- new product

MERGE INTO Demo_PriceList AS t
USING Demo_NewPrices AS s
    ON t.ProductID = s.ProductID
WHEN MATCHED THEN
    UPDATE SET Price = s.Price
WHEN NOT MATCHED THEN
    INSERT (ProductID, ProductName, Price) VALUES (s.ProductID, s.ProductName, s.Price);

SELECT * FROM Demo_PriceList ORDER BY ProductID;
DROP TABLE Demo_PriceList;
DROP TABLE Demo_NewPrices;
