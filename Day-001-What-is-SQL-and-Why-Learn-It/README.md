# Day 001 · What is SQL and Why Learn It

_Introduction_

## Data, databases and SQL
- **Data** is any recorded fact: a name, a price, a date, a reading from a meter.
- A **database** is an organised collection of data stored on a computer so it can be searched, changed and protected easily.
- A **Database Management System (DBMS)** is the software that stores and manages the database: SQL Server, MySQL, PostgreSQL, Oracle, SQLite.
- **SQL** (Structured Query Language, pronounced "S-Q-L" or "sequel") is the language we use to **talk to a relational database**: ask questions, add data, change it, delete it, and define the structure.

```
 You  --->  SQL query  --->  DBMS (SQL Server)  --->  Database (tables)
 You  <---  result table <--------------------------------
```

## Why learn SQL?
1. **Every company uses databases.** Banks, shops, hospitals, power utilities, apps, games: all store their data in databases.
2. **It is required for many jobs**: data analyst, data scientist, data engineer, backend developer, business analyst, ML engineer.
3. **It is easy to start**: SQL reads almost like English. `SELECT name FROM students WHERE marks > 90`.
4. **It is powerful**: one query can summarise millions of rows in seconds.
5. **It lasts**: SQL was created in the 1970s and is still the standard. What you learn today stays useful.
6. **Same skill everywhere**: SQL Server, MySQL, PostgreSQL, Oracle, Snowflake, BigQuery, Databricks all speak SQL with small differences ("dialects").

## What SQL code looks like
```sql
SELECT FirstName, Country      -- which columns
FROM Customers                 -- from which table
WHERE Score > 500              -- which rows
ORDER BY Score DESC;           -- in which order
```
- SQL **keywords are not case-sensitive**: `select` = `SELECT`. Writing keywords in CAPITALS is a common style that makes queries easier to read.
- A query can be on one line or many lines; spaces and new lines do not matter.
- The semicolon `;` ends a statement (optional in SQL Server, required in many other databases, so get used to it).
- `--` starts a one-line comment, `/* ... */` a multi-line comment.

## About this course
- Dialect: **Microsoft SQL Server (T-SQL)**, the same SQL you will meet in many companies. Notes show the MySQL and PostgreSQL way when it is different.
- Every day uses the small practice database **ShopDB** (set up on Day 4), so you can check every result by eye.

## Examples

### Example 1: Your first look at SQL (run it after Day 4's setup)  ([`example_1.sql`](example_1.sql))

```sql
-- Show every column and every row of the Customers table
SELECT *
FROM Customers;

-- Show only two columns
SELECT FirstName, Country
FROM Customers;
```

### Example 2: A question answered with SQL  ([`example_2.sql`](example_2.sql))

```sql
-- "Which customers have a score above 700, best first?"
SELECT FirstName, Country, Score
FROM Customers
WHERE Score > 700
ORDER BY Score DESC;
```

### Example 3: SQL as a calculator and comments  ([`example_3.sql`](example_3.sql))

```sql
/* SQL can calculate even without a table.
   This is a multi-line comment. */
SELECT 25 * 4 AS Result;            -- a one-line comment
SELECT 'Hello SQL' AS Greeting;     -- text goes in single quotes
SELECT 55000 * 1.18 AS PriceWithGST;
```

## Practice

1. In your own words, what is the difference between a database, a DBMS and SQL?
2. Name five apps you use daily that must use a database. What data might they store?
3. Read the query in example 2 aloud as an English sentence.
4. Rewrite example 2 in lower case. Does it still work?

---

[🏠 Home](../README.md) · [Day 002 ➡](../Day-002-What-is-a-Database-Types-Tables-Rows-Columns-and-Keys/README.md)
