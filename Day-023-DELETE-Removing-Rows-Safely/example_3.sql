-- Day 023 · DELETE: Removing Rows Safely — Soft delete instead of DELETE
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT * INTO Demo_Products FROM Products;
ALTER TABLE Demo_Products ADD IsActive INT;
UPDATE Demo_Products SET IsActive = 1;

-- "Delete" product 107 but keep its history
UPDATE Demo_Products SET IsActive = 0 WHERE ProductID = 107;

SELECT ProductID, ProductName, IsActive FROM Demo_Products;
SELECT ProductName FROM Demo_Products WHERE IsActive = 1;    -- what the app shows
DROP TABLE Demo_Products;
