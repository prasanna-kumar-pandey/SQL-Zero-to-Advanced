-- Day 015 · Data Types in SQL Server — A table using many types
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

CREATE TABLE Demo_Types (
    ID         INT,
    Age        TINYINT,
    Price      DECIMAL(10, 2),
    Reading    FLOAT,
    Code       CHAR(3),
    Name       NVARCHAR(100),
    BirthDate  DATE,
    LoginTime  DATETIME2,
    IsActive   BIT
);
INSERT INTO Demo_Types VALUES (1, 25, 1499.99, 230.75, 'IND', N'Prasanna', '1998-01-13', '2026-11-25 10:30:00', 1);
SELECT * FROM Demo_Types;
DROP TABLE Demo_Types;
