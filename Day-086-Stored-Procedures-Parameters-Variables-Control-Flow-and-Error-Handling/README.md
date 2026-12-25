# Day 086 · Stored Procedures: Parameters, Variables, Control Flow and Error Handling

_Advanced SQL Techniques_

## Parameters
```sql
CREATE PROCEDURE dbo.GetCustomersByCountry
    @Country VARCHAR(50) = 'India'        -- default value
AS ...
EXEC dbo.GetCustomersByCountry @Country = 'USA';
```
**OUTPUT** parameters return values: `@Total INT OUTPUT` … `EXEC p @Total = @x OUTPUT`.

## Variables
```sql
DECLARE @AvgScore DECIMAL(10,2);
SET @AvgScore = (SELECT AVG(Score) FROM Customers);   -- or SELECT @AvgScore = AVG(Score) FROM ...
PRINT CONCAT('Average: ', @AvgScore);
```

## Control flow
`IF ... ELSE`, `BEGIN ... END` blocks, `WHILE` loops, `RETURN`.

## Error handling
```sql
BEGIN TRY
    BEGIN TRANSACTION;
        ...statements...
    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;
    PRINT ERROR_MESSAGE();            -- also ERROR_NUMBER(), ERROR_LINE(), ERROR_PROCEDURE()
    THROW;                            -- re-raise to the caller (optional)
END CATCH;
```
- `THROW 50001, 'message', 1;` raises your own error.
- Always validate parameters at the start of the procedure.

## Examples

### Example 1: Parameters with defaults  ([`example_1.sql`](example_1.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.GetCustomerSummary
    @Country VARCHAR(50) = 'India'
AS
BEGIN
    SET NOCOUNT ON;
    SELECT @Country AS Country, COUNT(*) AS Customers, AVG(Score) AS AvgScore
    FROM Customers
    WHERE Country = @Country;
END;
GO
EXEC dbo.GetCustomerSummary;                       -- uses the default
EXEC dbo.GetCustomerSummary @Country = 'Germany';
DROP PROCEDURE dbo.GetCustomerSummary;
```

### Example 2: Variables, IF/ELSE, PRINT and OUTPUT  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.CheckCustomerData
    @Country VARCHAR(50),
    @MissingScores INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT @MissingScores = COUNT(*) FROM Customers WHERE Country = @Country AND Score IS NULL;
    IF @MissingScores > 0
    BEGIN
        PRINT CONCAT('Fixing ', @MissingScores, ' missing scores in ', @Country);
        UPDATE Customers SET Score = 0 WHERE Country = @Country AND Score IS NULL;
    END
    ELSE
        PRINT 'No missing scores found';
    SELECT FirstName, Score FROM Customers WHERE Country = @Country;
END;
GO
DECLARE @n INT;
EXEC dbo.CheckCustomerData @Country = 'Germany', @MissingScores = @n OUTPUT;
SELECT @n AS ScoresFixed;
DROP PROCEDURE dbo.CheckCustomerData;
```

### Example 3: A safe order procedure with TRY/CATCH and a transaction  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
CREATE OR ALTER PROCEDURE dbo.PlaceOrder
    @OrderID INT, @CustomerID INT, @ProductID INT, @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF @Quantity <= 0
            THROW 50001, 'Quantity must be positive', 1;
        IF NOT EXISTS (SELECT 1 FROM Customers WHERE CustomerID = @CustomerID)
            THROW 50002, 'Unknown customer', 1;
        BEGIN TRANSACTION;
            INSERT INTO Orders (OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, OrderStatus, Quantity, Sales, CreatedAt)
            SELECT @OrderID, @ProductID, @CustomerID, NULL, CAST(GETDATE() AS DATE), 'Pending',
                   @Quantity, @Quantity * Price, SYSDATETIME()
            FROM Products WHERE ProductID = @ProductID;
            IF @@ROWCOUNT = 0 THROW 50003, 'Unknown product', 1;
        COMMIT;
        PRINT 'Order placed';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK;
        PRINT CONCAT('Order failed: ', ERROR_MESSAGE());
    END CATCH;
END;
GO
EXEC dbo.PlaceOrder @OrderID = 2001, @CustomerID = 2, @ProductID = 104, @Quantity = 2;   -- works
EXEC dbo.PlaceOrder @OrderID = 2002, @CustomerID = 99, @ProductID = 104, @Quantity = 1;  -- unknown customer
EXEC dbo.PlaceOrder @OrderID = 2003, @CustomerID = 2, @ProductID = 104, @Quantity = 0;   -- bad quantity
DROP PROCEDURE dbo.PlaceOrder;
```

## Practice

1. A procedure with @MinPrice and @MaxPrice parameters returning products in that range.
2. A procedure that gives a raise of @Pct percent to a department, inside a transaction.
3. Make the raise procedure refuse a percentage above 20 with THROW.
4. A WHILE loop that prints the numbers 1 to 5.

---

[⬅ Day 085](../Day-085-Stored-Procedures-Basics/README.md) · [🏠 Home](../README.md) · [Day 087 ➡](../Day-087-Triggers/README.md)
