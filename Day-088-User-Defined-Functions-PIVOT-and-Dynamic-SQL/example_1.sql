-- Day 088 · User-Defined Functions, PIVOT and Dynamic SQL — A scalar function and an inline table-valued function
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only]
CREATE OR ALTER FUNCTION dbo.fn_PriceWithGST (@Price DECIMAL(12,2), @Rate DECIMAL(5,2) = 18)
RETURNS DECIMAL(12,2)
AS
BEGIN
    RETURN @Price * (1 + @Rate / 100);
END;
GO
CREATE OR ALTER FUNCTION dbo.fn_OrdersOfCustomer (@CustomerID INT)
RETURNS TABLE
AS
RETURN (
    SELECT OrderID, OrderDate, Sales FROM Orders WHERE CustomerID = @CustomerID
);
GO
SELECT ProductName, Price, dbo.fn_PriceWithGST(Price, DEFAULT) AS WithGST FROM Products;
SELECT * FROM dbo.fn_OrdersOfCustomer(1);
DROP FUNCTION dbo.fn_PriceWithGST;
DROP FUNCTION dbo.fn_OrdersOfCustomer;
