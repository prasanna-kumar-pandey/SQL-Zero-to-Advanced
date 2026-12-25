# Day 015 · Data Types in SQL Server

_Data Definition (DDL)_

## Why data types matter
Every column has a **data type**. It decides what can be stored, how much space it takes, and which operations work (you cannot add two `DATE`s, you can compare them).

## The most used types
| Category | Type | Stores | Example |
|----------|------|--------|---------|
| Whole numbers | `TINYINT` (0–255), `SMALLINT`, `INT` (±2.1 billion), `BIGINT` | integers | `Quantity INT` |
| Exact decimals | `DECIMAL(p, s)` = `NUMERIC(p, s)` | p digits in total, s after the point | `Price DECIMAL(10,2)` → 99999999.99 |
| Money | `MONEY` | currency (prefer DECIMAL) | |
| Approximate | `FLOAT`, `REAL` | scientific values (rounding errors possible) | `Voltage FLOAT` |
| Fixed text | `CHAR(n)` | always n characters (padded) | `Gender CHAR(1)` |
| Variable text | `VARCHAR(n)`, `VARCHAR(MAX)` | up to n characters | `City VARCHAR(50)` |
| Unicode text | `NCHAR(n)`, `NVARCHAR(n)` | any language (Hindi, Chinese, emoji) | `Name NVARCHAR(100)` |
| Date | `DATE` | 2025-06-01 | `OrderDate DATE` |
| Time | `TIME` | 14:30:00 | |
| Date and time | `DATETIME2`, `DATETIME`, `SMALLDATETIME` | 2025-06-01 14:30:00.0000000 | `CreatedAt DATETIME2` |
| With time zone | `DATETIMEOFFSET` | + offset | |
| True/false | `BIT` | 0, 1 or NULL | `IsActive BIT` |
| IDs | `UNIQUEIDENTIFIER` | GUID | |
| Binary | `VARBINARY(MAX)` | files, images | |

## Choosing well
- Use the **smallest type that is safe**: `TINYINT` for age, `INT` for counts.
- Use **DECIMAL for money**, never FLOAT.
- Use **NVARCHAR** for names that can contain non-English letters.
- Store dates as **DATE/DATETIME2**, never as text.

| SQL Server | MySQL | PostgreSQL |
|------------|-------|------------|
| `NVARCHAR(50)` | `VARCHAR(50)` (utf8mb4) | `VARCHAR(50)` |
| `DATETIME2` | `DATETIME` | `TIMESTAMP` |
| `BIT` | `TINYINT(1)` / `BOOLEAN` | `BOOLEAN` |
| `INT IDENTITY(1,1)` | `INT AUTO_INCREMENT` | `INT GENERATED ALWAYS AS IDENTITY` / `SERIAL` |

## Examples

### Example 1: See the data types of ShopDB's columns  ([`example_1.sql`](example_1.sql))

```sql
SELECT TABLE_NAME, COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN ('Customers', 'Orders')
ORDER BY TABLE_NAME, ORDINAL_POSITION;
```

### Example 2: Exact DECIMAL vs approximate FLOAT  ([`example_2.sql`](example_2.sql))

```sql
SELECT
    CAST(0.1 AS DECIMAL(10,2)) + CAST(0.2 AS DECIMAL(10,2)) AS DecimalSum,   -- exactly 0.30
    CAST(0.1 AS FLOAT) + CAST(0.2 AS FLOAT)                 AS FloatSum;     -- 0.30000000000000004
```

### Example 3: A table using many types  ([`example_3.sql`](example_3.sql))

```sql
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
```

## Practice

1. Choose data types for: mobile number, PIN code, salary, rating 1–5, product description, exam date.
2. Why should a mobile number not be an INT?
3. What is the largest value of `DECIMAL(5,2)`?
4. When would you use NVARCHAR instead of VARCHAR?

---

[⬅ Day 014](../Day-014-Query-Order-and-Execution-Order-Putting-It-All-Together/README.md) · [🏠 Home](../README.md) · [Day 016 ➡](../Day-016-CREATE-TABLE-with-Constraints/README.md)
