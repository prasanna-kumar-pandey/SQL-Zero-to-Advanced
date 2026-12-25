-- Day 107 · Cursors and WHILE Loops vs. Set-Based SQL — A cursor, step by step
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
USE ShopDB;
GO
-- One message per country with its number of customers
DECLARE @country VARCHAR(50), @customers INT;

DECLARE country_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT Country, COUNT(*) FROM Customers GROUP BY Country ORDER BY Country;

OPEN country_cursor;
FETCH NEXT FROM country_cursor INTO @country, @customers;

WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT CONCAT(@country, ': ', @customers, ' customer(s)');
    -- here you could EXEC a procedure for this country
    FETCH NEXT FROM country_cursor INTO @country, @customers;
END;

CLOSE country_cursor;
DEALLOCATE country_cursor;
