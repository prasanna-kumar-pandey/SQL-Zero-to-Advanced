-- Day 091 · Index Types: Unique, Composite, Covering, Filtered and Columnstore — Unique and composite indexes
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

CREATE UNIQUE INDEX UX_Products_Name ON Products (ProductName);
-- INSERT INTO Products VALUES (109, 'Laptop', 'Electronics', 50000);   -- would fail: duplicate name

CREATE INDEX IX_Customers_Country_Score ON Customers (Country, Score);
SELECT FirstName, Score FROM Customers WHERE Country = 'India' AND Score > 600;   -- uses both columns
SELECT FirstName FROM Customers WHERE Country = 'USA';                            -- uses the first column

DROP INDEX UX_Products_Name;
DROP INDEX IX_Customers_Country_Score;
