# Day 100 · AI for Translating Between Databases and Generating Sample Data

_AI & SQL_

## Translating SQL dialects
Most SQL is standard, but every database has its own functions and syntax. AI translates well; still test the result on the target database.
| SQL Server | MySQL | PostgreSQL |
|------------|-------|------------|
| `SELECT TOP 5 ...` | `... LIMIT 5` | `... LIMIT 5` |
| `ISNULL(a, b)` | `IFNULL(a, b)` | `COALESCE(a, b)` |
| `LEN(x)` | `CHAR_LENGTH(x)` | `LENGTH(x)` |
| `GETDATE()` | `NOW()` | `NOW()` |
| `DATEADD(day, 7, d)` | `DATE_ADD(d, INTERVAL 7 DAY)` | `d + INTERVAL '7 days'` |
| `DATEDIFF(day, a, b)` | `DATEDIFF(b, a)` | `b - a` |
| `FORMAT(d, 'yyyy-MM')` | `DATE_FORMAT(d, '%Y-%m')` | `TO_CHAR(d, 'YYYY-MM')` |
| `STRING_AGG(x, ',')` | `GROUP_CONCAT(x)` | `STRING_AGG(x, ',')` |
| `IDENTITY(1,1)` | `AUTO_INCREMENT` | `GENERATED ALWAYS AS IDENTITY` |
| `WITH cte AS` (recursive) | `WITH RECURSIVE` | `WITH RECURSIVE` |
| `SELECT ... INTO new` | `CREATE TABLE new AS SELECT` | `CREATE TABLE new AS SELECT` |

Prompt: "Translate this T-SQL to PostgreSQL 16. Keep the logic identical and list every change you made."

## Generating sample data
"Create a table `Students(ID, Name, Branch, CGPA, City)` and INSERT 30 realistic Indian sample rows with some NULLs and a few duplicate names." AI-generated data is great for practice and testing. Check that it respects your constraints and covers edge cases (NULLs, empty strings, zero, very large values, dates at month ends).

## Examples

### Example 1: A query translated to three dialects  ([`example_1.sql`](example_1.sql))

```sql
-- SQL Server (T-SQL), runs on ShopDB:
SELECT TOP 3
    CONCAT(FirstName, ' ', ISNULL(LastName, '')) AS FullName,
    LEN(FirstName)                               AS NameLength,
    DATEDIFF(day, JoinDate, '2025-12-31')        AS DaysAsMember
FROM Customers
ORDER BY DaysAsMember DESC;
/* MySQL:
SELECT CONCAT(FirstName, ' ', IFNULL(LastName, '')) AS FullName,
       CHAR_LENGTH(FirstName) AS NameLength,
       DATEDIFF('2025-12-31', JoinDate) AS DaysAsMember
FROM Customers ORDER BY DaysAsMember DESC LIMIT 3;

PostgreSQL:
SELECT CONCAT(FirstName, ' ', COALESCE(LastName, '')) AS FullName,
       LENGTH(FirstName) AS NameLength,
       DATE '2025-12-31' - JoinDate AS DaysAsMember
FROM Customers ORDER BY DaysAsMember DESC LIMIT 3;   */
```

### Example 2: AI-generated sample data for practice  ([`example_2.sql`](example_2.sql))

```sql
/* PROMPT: Create a table Students(StudentID, Name, Branch, CGPA, City) and insert 8 realistic
   rows including NULLs and a duplicate name, then show branch-wise statistics. */
DROP TABLE IF EXISTS Demo_StudentsAI;
CREATE TABLE Demo_StudentsAI (
    StudentID INT PRIMARY KEY,
    Name      VARCHAR(50) NOT NULL,
    Branch    VARCHAR(10),
    CGPA      DECIMAL(4, 2) CHECK (CGPA BETWEEN 0 AND 10),
    City      VARCHAR(50)
);
INSERT INTO Demo_StudentsAI VALUES
    (1, 'Aditya Verma', 'EE',  8.45, 'Kurukshetra'),
    (2, 'Sakshi Jain',  'CSE', 9.12, 'Jaipur'),
    (3, 'Rohit Yadav',  'ME',  6.80, NULL),
    (4, 'Aditya Verma', 'ECE', 7.95, 'Lucknow'),
    (5, 'Fatima Khan',  'EE',  NULL, 'Bhopal'),
    (6, 'Manpreet Kaur','CSE', 8.70, 'Ludhiana'),
    (7, 'Gaurav Mishra','EE',  7.10, 'Satna'),
    (8, 'Ananya Ghosh', NULL,  9.40, 'Kolkata');
SELECT COALESCE(Branch, 'Unknown') AS Branch, COUNT(*) AS Students, ROUND(AVG(CGPA), 2) AS AvgCGPA
FROM Demo_StudentsAI
GROUP BY Branch;
DROP TABLE Demo_StudentsAI;
```

### Example 3: Generating a large test table with SQL itself  ([`example_3.sql`](example_3.sql))

```sql
-- 1,000 random-looking meter readings from a number sequence (no AI needed)
WITH n AS (
    SELECT 1 AS i
    UNION ALL
    SELECT i + 1 FROM n WHERE i < 1000
)
SELECT
    i                                    AS ReadingID,
    (i % 50) + 1                         AS MeterID,
    DATEADD(hour, i, CAST('2025-01-01' AS DATETIME2)) AS ReadingTime,
    ROUND(200 + (i * 37 % 61) / 2.0, 1)  AS Voltage
INTO Demo_Readings
FROM n
OPTION (MAXRECURSION 1000);
SELECT COUNT(*) AS Rows_, MIN(Voltage) AS MinV, MAX(Voltage) AS MaxV FROM Demo_Readings;
DROP TABLE Demo_Readings;
```

## Practice

1. Ask an AI to translate the recursive org-chart CTE to PostgreSQL and run it there.
2. Generate 20 sample rows for an electricity-bill table with an AI and load them.
3. Which of these needs changes when moving to MySQL: TOP, COALESCE, STRING_AGG, CASE?
4. Write a prompt that asks the AI to list every change it made while translating.

---

[⬅ Day 099](../Day-099-AI-for-Errors-Explaining-Messages-and-Fixing-Bugs/README.md) · [🏠 Home](../README.md) · [Day 101 ➡](../Day-101-AI-for-Performance-Optimization-and-a-Safe-AI-Workflow/README.md)
