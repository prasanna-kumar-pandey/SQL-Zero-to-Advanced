![SQL course cover: 107 strands joining two tables](images/cover.png)

# 🗄️ SQL: Zero to Advanced (Day-wise)

A complete **day-by-day SQL course**. You start with "what is a database?", then learn to query data with `SELECT`, create and change tables, filter, join and combine data, use string, number, date and NULL functions, `CASE`, aggregate and **window functions**, subqueries, **CTEs**, views, temporary tables, **stored procedures** and **triggers**, **indexes**, partitions and performance tuning, and how to use **AI tools** to write and check SQL.

**107 days · 321 SQL files**

Every day folder has:

- 📖 **`README.md`**: easy notes (the idea, the syntax, tables, diagrams in words, common mistakes)
- 💻 **`example_1.sql`, `example_2.sql`, `example_3.sql`**: queries with comments on every important line
- 🏋️ **Practice**: questions to solve yourself
- ⬅ ➡ links to the previous and next day

## 🛠️ Setup (Day 4 explains every step)

1. Install **SQL Server Express** (free) and **SQL Server Management Studio (SSMS)** or **Azure Data Studio**.
2. Download this course:
   ```bash
   git clone https://github.com/prasanna-kumar-pandey/SQL-Zero-to-Advanced.git
   ```
3. Open **[`datasets/ShopDB_sqlserver.sql`](datasets/ShopDB_sqlserver.sql)** in SSMS and press **Execute**. It creates the practice database **ShopDB** with 5 tables.
4. Start at **[Day 001](Day-001-What-is-SQL-and-Why-Learn-It/README.md)**.

Using **MySQL** or **PostgreSQL** instead? Use [`datasets/ShopDB_mysql.sql`](datasets/ShopDB_mysql.sql) or [`datasets/ShopDB_postgresql.sql`](datasets/ShopDB_postgresql.sql). The course is written in SQL Server's dialect (T-SQL) and every day's notes show the MySQL/PostgreSQL version wherever the syntax is different.

## 🗃️ The practice database: ShopDB

| Table | Rows | What it holds |
|-------|------|---------------|
| `Customers` | 10 | CustomerID, FirstName, LastName, City, Country, Score, JoinDate |
| `Employees` | 8 | EmployeeID, FirstName, LastName, Department, BirthDate, Gender, Salary, ManagerID |
| `Products` | 8 | ProductID, ProductName, Category, Price |
| `Orders` | 16 | OrderID, ProductID, CustomerID, SalesPersonID, OrderDate, ShipDate, OrderStatus, ShipCity, Quantity, Sales, CreatedAt |
| `OrdersArchive` | 6 | older orders, same columns as `Orders` |

```
Customers (CustomerID) 1 ──< Orders >── 1 Products (ProductID)
                                │
Employees (EmployeeID) 1 ───────┘ (SalesPersonID)      Employees.ManagerID ──> Employees.EmployeeID
```

The data is small on purpose: you can check every answer by eye. It also contains NULLs, a customer with no orders, a product never sold and an employee who sold nothing, so every kind of join and NULL case can be practised. The CSV versions of the tables are in [`datasets/csv`](datasets/csv).

### ✅ Tested code
Every query was executed automatically against ShopDB (translated from T-SQL and run on an embedded SQL engine) to make sure it works. Files with features that only exist in SQL Server, such as stored procedures, triggers, index options and partitions, carry the note `[SQL Server only]` at the top and were syntax-checked.

## 🎯 Phases

| Phase | What you learn |
|-------|----------------|
| **Introduction** | What SQL and databases are, types of databases, SQL command groups, installing SQL Server and SSMS, the ShopDB data model |
| **Query Data (SELECT)** | `SELECT`, `FROM`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`, `DISTINCT`, `TOP`, query order and execution order |
| **Data Definition (DDL)** | Data types, `CREATE TABLE` with constraints, `ALTER`, `DROP`, `TRUNCATE`, schemas |
| **Data Manipulation (DML)** | `INSERT`, `INSERT ... SELECT`, `UPDATE`, `DELETE`, transactions, `MERGE` |
| **Filtering Data** | Comparison and logical operators, `BETWEEN`, `IN`, `LIKE`, NULL filters |
| **Combining Data** | INNER, LEFT, RIGHT, FULL joins, anti joins, CROSS and SELF joins, choosing joins, multi-table joins, `UNION`, `UNION ALL`, `EXCEPT`, `INTERSECT` |
| **Row-Level Functions** | String, numeric, date and time functions, formatting and casting, NULL functions, `CASE` |
| **Aggregation & Analytical Functions** | Aggregates, window basics and frames, window aggregates, `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `CUME_DIST`, `PERCENT_RANK`, `LAG`, `LEAD`, `FIRST_VALUE`, `LAST_VALUE` |
| **Advanced SQL Techniques** | Subqueries, correlated subqueries, `EXISTS`, CTEs (recursive too), views, CTAS and temp tables, stored procedures, triggers, functions, security |
| **Performance Optimization** | Indexes (clustered, non-clustered, columnstore, unique, filtered), execution plans, partitions, performance tips |
| **AI & SQL** | Using AI assistants to generate, explain, document, debug, translate and optimise SQL, and how to check what the AI gives you |
| **Beyond the Basics** | `ROLLUP`, `CUBE`, `GROUPING SETS`, `CROSS APPLY` / `OUTER APPLY`, normalization and ER design, isolation levels, locks and deadlocks, JSON in SQL, cursors and loops |

## 👤 Author

**Prasanna Kumar Pandey**, PhD Scholar (Electrical Engineering, Artificial Neural Networks), NIT Kurukshetra · GitHub: [@prasanna-kumar-pandey](https://github.com/prasanna-kumar-pandey) · LinkedIn: [prasanna-kumar-pandey](https://www.linkedin.com/in/prasanna-kumar-pandey)

More from me: [Python](https://github.com/prasanna-kumar-pandey/Python-Zero-to-Advanced) · [Machine Learning](https://github.com/prasanna-kumar-pandey/Machine-Learning-Zero-to-Advanced) · [MATLAB](https://github.com/prasanna-kumar-pandey/MATLAB-Zero-to-Advanced) · [C](https://github.com/prasanna-kumar-pandey/C-Programming-Zero-to-Advanced) · [C++](https://github.com/prasanna-kumar-pandey/CPP-Zero-to-Advanced) · [Java](https://github.com/prasanna-kumar-pandey/Java-Zero-to-Advanced) · [DSA with Java](https://github.com/prasanna-kumar-pandey/DSA-with-Java) · [AgentML Studio](https://github.com/prasanna-kumar-pandey/AgentML-Studio)

If this course helps you, please ⭐ star the repo and share it!

# 📅 Day-wise Contents

## Introduction (Day 1 – Day 5)

_What SQL is, why to learn it, databases and their types, SQL command groups, setting up SQL Server and the ShopDB practice database._

| Day | Topic | Files |
|-----|-------|-------|
| 001 | [What is SQL and Why Learn It](Day-001-What-is-SQL-and-Why-Learn-It/README.md) | 3 |
| 002 | [What is a Database: Types, Tables, Rows, Columns and Keys](Day-002-What-is-a-Database-Types-Tables-Rows-Columns-and-Keys/README.md) | 3 |
| 003 | [SQL Commands: DDL, DML, DQL, DCL and TCL](Day-003-SQL-Commands-DDL-DML-DQL-DCL-and-TCL/README.md) | 3 |
| 004 | [Setup: Install SQL Server and SSMS and Create ShopDB](Day-004-Setup-Install-SQL-Server-and-SSMS-and-Create-ShopDB/README.md) | 3 |
| 005 | [The ShopDB Data Model and Writing Good SQL](Day-005-The-ShopDB-Data-Model-and-Writing-Good-SQL/README.md) | 3 |

## Query Data (SELECT) (Day 6 – Day 14)

_Reading data: SELECT, FROM, WHERE, ORDER BY, GROUP BY, HAVING, DISTINCT, TOP, and the order in which SQL runs a query._

| Day | Topic | Files |
|-----|-------|-------|
| 006 | [SELECT and FROM: Choosing Columns and Aliases](Day-006-SELECT-and-FROM-Choosing-Columns-and-Aliases/README.md) | 3 |
| 007 | [Expressions and Calculated Columns in SELECT](Day-007-Expressions-and-Calculated-Columns-in-SELECT/README.md) | 3 |
| 008 | [WHERE: Filtering Rows](Day-008-WHERE-Filtering-Rows/README.md) | 3 |
| 009 | [ORDER BY: Sorting the Result](Day-009-ORDER-BY-Sorting-the-Result/README.md) | 3 |
| 010 | [GROUP BY: Summarising Data](Day-010-GROUP-BY-Summarising-Data/README.md) | 3 |
| 011 | [HAVING: Filtering Groups](Day-011-HAVING-Filtering-Groups/README.md) | 3 |
| 012 | [DISTINCT: Removing Duplicate Rows](Day-012-DISTINCT-Removing-Duplicate-Rows/README.md) | 3 |
| 013 | [TOP, TOP WITH TIES and Paging with OFFSET-FETCH](Day-013-TOP-TOP-WITH-TIES-and-Paging-with-OFFSET-FETCH/README.md) | 3 |
| 014 | [Query Order and Execution Order: Putting It All Together](Day-014-Query-Order-and-Execution-Order-Putting-It-All-Together/README.md) | 3 |

## Data Definition (DDL) (Day 15 – Day 19)

_Data types, CREATE TABLE with constraints, ALTER, DROP, TRUNCATE, schemas and databases._

| Day | Topic | Files |
|-----|-------|-------|
| 015 | [Data Types in SQL Server](Day-015-Data-Types-in-SQL-Server/README.md) | 3 |
| 016 | [CREATE TABLE with Constraints](Day-016-CREATE-TABLE-with-Constraints/README.md) | 3 |
| 017 | [ALTER TABLE: Changing a Table's Structure](Day-017-ALTER-TABLE-Changing-a-Table-s-Structure/README.md) | 3 |
| 018 | [DROP and TRUNCATE: Removing Tables and Data](Day-018-DROP-and-TRUNCATE-Removing-Tables-and-Data/README.md) | 3 |
| 019 | [Schemas, Databases and Naming Objects](Day-019-Schemas-Databases-and-Naming-Objects/README.md) | 3 |

## Data Manipulation (DML) (Day 20 – Day 25)

_INSERT, INSERT from SELECT, SELECT INTO, UPDATE, DELETE, transactions and MERGE._

| Day | Topic | Files |
|-----|-------|-------|
| 020 | [INSERT: Adding Rows](Day-020-INSERT-Adding-Rows/README.md) | 3 |
| 021 | [INSERT ... SELECT and SELECT INTO: Copying Data](Day-021-INSERT-SELECT-and-SELECT-INTO-Copying-Data/README.md) | 3 |
| 022 | [UPDATE: Changing Existing Rows](Day-022-UPDATE-Changing-Existing-Rows/README.md) | 3 |
| 023 | [DELETE: Removing Rows Safely](Day-023-DELETE-Removing-Rows-Safely/README.md) | 3 |
| 024 | [Transactions: BEGIN, COMMIT, ROLLBACK and ACID](Day-024-Transactions-BEGIN-COMMIT-ROLLBACK-and-ACID/README.md) | 3 |
| 025 | [MERGE and Upserts: Insert or Update in One Statement](Day-025-MERGE-and-Upserts-Insert-or-Update-in-One-Statement/README.md) | 3 |

## Filtering Data (Day 26 – Day 32)

_Comparison and logical operators, BETWEEN, IN, LIKE and wildcards, NULL filters and complex conditions._

| Day | Topic | Files |
|-----|-------|-------|
| 026 | [Comparison Operators](Day-026-Comparison-Operators/README.md) | 3 |
| 027 | [Logical Operators: AND, OR, NOT](Day-027-Logical-Operators-AND-OR-NOT/README.md) | 3 |
| 028 | [BETWEEN: Ranges](Day-028-BETWEEN-Ranges/README.md) | 3 |
| 029 | [IN and NOT IN: Matching a List](Day-029-IN-and-NOT-IN-Matching-a-List/README.md) | 3 |
| 030 | [LIKE and Wildcards: Searching Text Patterns](Day-030-LIKE-and-Wildcards-Searching-Text-Patterns/README.md) | 3 |
| 031 | [Filtering NULLs: IS NULL and IS NOT NULL](Day-031-Filtering-NULLs-IS-NULL-and-IS-NOT-NULL/README.md) | 3 |
| 032 | [Complex Filters: Combining Everything](Day-032-Complex-Filters-Combining-Everything/README.md) | 3 |

## Combining Data (Day 33 – Day 46)

_Joins (inner, left, right, full, anti, cross, self), choosing and chaining joins, and the set operators UNION, UNION ALL, EXCEPT and INTERSECT._

| Day | Topic | Files |
|-----|-------|-------|
| 033 | [Combining Data: Joins vs Set Operators](Day-033-Combining-Data-Joins-vs-Set-Operators/README.md) | 3 |
| 034 | [INNER JOIN](Day-034-INNER-JOIN/README.md) | 3 |
| 035 | [LEFT JOIN](Day-035-LEFT-JOIN/README.md) | 3 |
| 036 | [RIGHT JOIN](Day-036-RIGHT-JOIN/README.md) | 3 |
| 037 | [FULL JOIN](Day-037-FULL-JOIN/README.md) | 3 |
| 038 | [LEFT ANTI JOIN: Rows Without a Match](Day-038-LEFT-ANTI-JOIN-Rows-Without-a-Match/README.md) | 3 |
| 039 | [RIGHT ANTI JOIN and FULL ANTI JOIN](Day-039-RIGHT-ANTI-JOIN-and-FULL-ANTI-JOIN/README.md) | 3 |
| 040 | [CROSS JOIN: Every Combination](Day-040-CROSS-JOIN-Every-Combination/README.md) | 3 |
| 041 | [SELF JOIN: A Table Joined to Itself](Day-041-SELF-JOIN-A-Table-Joined-to-Itself/README.md) | 3 |
| 042 | [How to Choose the Right Join and Join Multiple Tables](Day-042-How-to-Choose-the-Right-Join-and-Join-Multiple-Tables/README.md) | 3 |
| 043 | [Set Operators Rules and UNION](Day-043-Set-Operators-Rules-and-UNION/README.md) | 3 |
| 044 | [UNION ALL](Day-044-UNION-ALL/README.md) | 3 |
| 045 | [EXCEPT](Day-045-EXCEPT/README.md) | 3 |
| 046 | [INTERSECT and Set Operator Use Cases](Day-046-INTERSECT-and-Set-Operator-Use-Cases/README.md) | 3 |

## Row-Level Functions (Day 47 – Day 60)

_String, numeric, date and time functions, formatting and type conversion, NULL functions and the CASE statement._

| Day | Topic | Files |
|-----|-------|-------|
| 047 | [Introduction to SQL Functions](Day-047-Introduction-to-SQL-Functions/README.md) | 3 |
| 048 | [String Functions: CONCAT, UPPER, LOWER](Day-048-String-Functions-CONCAT-UPPER-LOWER/README.md) | 3 |
| 049 | [String Functions: TRIM and REPLACE](Day-049-String-Functions-TRIM-and-REPLACE/README.md) | 3 |
| 050 | [String Functions: LEN, LEFT, RIGHT, SUBSTRING and CHARINDEX](Day-050-String-Functions-LEN-LEFT-RIGHT-SUBSTRING-and-CHARINDEX/README.md) | 3 |
| 051 | [More String Functions: REVERSE, REPLICATE, STRING_AGG, STRING_SPLIT](Day-051-More-String-Functions-REVERSE-REPLICATE-STRING-AGG-STRING-SPLIT/README.md) | 3 |
| 052 | [Numeric Functions: ROUND, ABS and Friends](Day-052-Numeric-Functions-ROUND-ABS-and-Friends/README.md) | 3 |
| 053 | [Date and Time Functions: Getting Parts of a Date](Day-053-Date-and-Time-Functions-Getting-Parts-of-a-Date/README.md) | 3 |
| 054 | [Date Formatting and Type Conversion: FORMAT, CONVERT, CAST](Day-054-Date-Formatting-and-Type-Conversion-FORMAT-CONVERT-CAST/README.md) | 3 |
| 055 | [Date Calculations: DATEADD, DATEDIFF and Validation](Day-055-Date-Calculations-DATEADD-DATEDIFF-and-Validation/README.md) | 3 |
| 056 | [NULL Functions: ISNULL and COALESCE](Day-056-NULL-Functions-ISNULL-and-COALESCE/README.md) | 3 |
| 057 | [NULLIF: Turning Values into NULL](Day-057-NULLIF-Turning-Values-into-NULL/README.md) | 3 |
| 058 | [IS NULL in Practice: NULL, Empty and Blank Values](Day-058-IS-NULL-in-Practice-NULL-Empty-and-Blank-Values/README.md) | 3 |
| 059 | [CASE Statement: Conditional Logic](Day-059-CASE-Statement-Conditional-Logic/README.md) | 3 |
| 060 | [CASE Use Cases: Conditional Aggregation and Data Cleaning](Day-060-CASE-Use-Cases-Conditional-Aggregation-and-Data-Cleaning/README.md) | 3 |

## Aggregation & Analytical Functions (Day 61 – Day 73)

_Aggregate functions, window basics and frames, window aggregates, ranking functions (ROW_NUMBER, RANK, DENSE_RANK, NTILE, CUME_DIST, PERCENT_RANK) and value functions (LAG, LEAD, FIRST_VALUE, LAST_VALUE)._

| Day | Topic | Files |
|-----|-------|-------|
| 061 | [Aggregate Functions: COUNT, SUM, AVG, MIN, MAX](Day-061-Aggregate-Functions-COUNT-SUM-AVG-MIN-MAX/README.md) | 3 |
| 062 | [Window Functions Basics: OVER and Why We Need Them](Day-062-Window-Functions-Basics-OVER-and-Why-We-Need-Them/README.md) | 3 |
| 063 | [Window Clauses: PARTITION BY, ORDER BY and the Frame](Day-063-Window-Clauses-PARTITION-BY-ORDER-BY-and-the-Frame/README.md) | 3 |
| 064 | [Window Aggregate Functions: COUNT](Day-064-Window-Aggregate-Functions-COUNT/README.md) | 3 |
| 065 | [Window Aggregate Functions: SUM](Day-065-Window-Aggregate-Functions-SUM/README.md) | 3 |
| 066 | [Window Aggregate Functions: AVG](Day-066-Window-Aggregate-Functions-AVG/README.md) | 3 |
| 067 | [Window Aggregate Functions: MIN and MAX](Day-067-Window-Aggregate-Functions-MIN-and-MAX/README.md) | 3 |
| 068 | [Window Ranking: ROW_NUMBER](Day-068-Window-Ranking-ROW-NUMBER/README.md) | 3 |
| 069 | [Window Ranking: RANK and DENSE_RANK](Day-069-Window-Ranking-RANK-and-DENSE-RANK/README.md) | 3 |
| 070 | [Window Ranking: NTILE](Day-070-Window-Ranking-NTILE/README.md) | 3 |
| 071 | [Window Ranking: CUME_DIST and PERCENT_RANK](Day-071-Window-Ranking-CUME-DIST-and-PERCENT-RANK/README.md) | 3 |
| 072 | [Window Value Functions: LAG and LEAD](Day-072-Window-Value-Functions-LAG-and-LEAD/README.md) | 3 |
| 073 | [Window Value Functions: FIRST_VALUE and LAST_VALUE](Day-073-Window-Value-Functions-FIRST-VALUE-and-LAST-VALUE/README.md) | 3 |

## Advanced SQL Techniques (Day 74 – Day 89)

_Subqueries, correlated subqueries and EXISTS, CTEs (also recursive), views, CTAS and temporary tables, stored procedures, triggers, user-defined functions, PIVOT, dynamic SQL and security._

| Day | Topic | Files |
|-----|-------|-------|
| 074 | [Subqueries Basics: Types and Where They Go](Day-074-Subqueries-Basics-Types-and-Where-They-Go/README.md) | 3 |
| 075 | [Subqueries in FROM and SELECT](Day-075-Subqueries-in-FROM-and-SELECT/README.md) | 3 |
| 076 | [Subqueries in WHERE: IN, ANY and ALL](Day-076-Subqueries-in-WHERE-IN-ANY-and-ALL/README.md) | 3 |
| 077 | [Correlated Subqueries and EXISTS](Day-077-Correlated-Subqueries-and-EXISTS/README.md) | 3 |
| 078 | [Subqueries vs Joins](Day-078-Subqueries-vs-Joins/README.md) | 3 |
| 079 | [CTE Basics: WITH and Standalone CTEs](Day-079-CTE-Basics-WITH-and-Standalone-CTEs/README.md) | 3 |
| 080 | [Multiple and Nested CTEs (Non-Recursive)](Day-080-Multiple-and-Nested-CTEs-Non-Recursive/README.md) | 3 |
| 081 | [Recursive CTEs: Sequences and Hierarchies](Day-081-Recursive-CTEs-Sequences-and-Hierarchies/README.md) | 3 |
| 082 | [CTE vs Subqueries vs Temp Tables vs Views](Day-082-CTE-vs-Subqueries-vs-Temp-Tables-vs-Views/README.md) | 3 |
| 083 | [Views](Day-083-Views/README.md) | 3 |
| 084 | [CTAS and Temporary Tables](Day-084-CTAS-and-Temporary-Tables/README.md) | 3 |
| 085 | [Stored Procedures: Basics](Day-085-Stored-Procedures-Basics/README.md) | 3 |
| 086 | [Stored Procedures: Parameters, Variables, Control Flow and Error Handling](Day-086-Stored-Procedures-Parameters-Variables-Control-Flow-and-Error-Handling/README.md) | 3 |
| 087 | [Triggers](Day-087-Triggers/README.md) | 3 |
| 088 | [User-Defined Functions, PIVOT and Dynamic SQL](Day-088-User-Defined-Functions-PIVOT-and-Dynamic-SQL/README.md) | 3 |
| 089 | [Security: Logins, Users, Roles, GRANT and REVOKE (DCL)](Day-089-Security-Logins-Users-Roles-GRANT-and-REVOKE-DCL/README.md) | 3 |

## Performance Optimization (Day 90 – Day 96)

_How SQL Server stores data, clustered, non-clustered, columnstore, unique and filtered indexes, index maintenance, execution plans, partitions and performance tips._

| Day | Topic | Files |
|-----|-------|-------|
| 090 | [Indexes Basics: Heap, Clustered and Non-Clustered](Day-090-Indexes-Basics-Heap-Clustered-and-Non-Clustered/README.md) | 3 |
| 091 | [Index Types: Unique, Composite, Covering, Filtered and Columnstore](Day-091-Index-Types-Unique-Composite-Covering-Filtered-and-Columnstore/README.md) | 3 |
| 092 | [Index Management: Usage, Missing Indexes and Fragmentation](Day-092-Index-Management-Usage-Missing-Indexes-and-Fragmentation/README.md) | 3 |
| 093 | [Execution Plans and Query Tuning](Day-093-Execution-Plans-and-Query-Tuning/README.md) | 3 |
| 094 | [Partitions](Day-094-Partitions/README.md) | 3 |
| 095 | [SQL Performance Tips (Part 1): Fetching and Filtering Data](Day-095-SQL-Performance-Tips-Part-1-Fetching-and-Filtering-Data/README.md) | 3 |
| 096 | [SQL Performance Tips (Part 2): Aggregation, Subqueries, DDL and Loading](Day-096-SQL-Performance-Tips-Part-2-Aggregation-Subqueries-DDL-and-Loading/README.md) | 3 |

## AI & SQL (Day 97 – Day 101)

_Using AI assistants (ChatGPT, Claude, Copilot and others) to generate, explain, style, document, debug, translate and optimise SQL, and how to check what they give you._

| Day | Topic | Files |
|-----|-------|-------|
| 097 | [AI for SQL: Generating Queries and Explaining Code](Day-097-AI-for-SQL-Generating-Queries-and-Explaining-Code/README.md) | 3 |
| 098 | [AI for Learning, Styling, Comments and Documentation](Day-098-AI-for-Learning-Styling-Comments-and-Documentation/README.md) | 3 |
| 099 | [AI for Errors: Explaining Messages and Fixing Bugs](Day-099-AI-for-Errors-Explaining-Messages-and-Fixing-Bugs/README.md) | 3 |
| 100 | [AI for Translating Between Databases and Generating Sample Data](Day-100-AI-for-Translating-Between-Databases-and-Generating-Sample-Data/README.md) | 3 |
| 101 | [AI for Performance Optimization and a Safe AI Workflow](Day-101-AI-for-Performance-Optimization-and-a-Safe-AI-Workflow/README.md) | 3 |

## Beyond the Basics (Day 102 – Day 107)

_Topics every SQL developer meets at work and in interviews: ROLLUP, CUBE and GROUPING SETS, CROSS APPLY and OUTER APPLY, normalization and database design, isolation levels, locks and deadlocks, JSON in SQL, and cursors and loops._

| Day | Topic | Files |
|-----|-------|-------|
| 102 | [Subtotals and Grand Totals: ROLLUP, CUBE and GROUPING SETS](Day-102-Subtotals-and-Grand-Totals-ROLLUP-CUBE-and-GROUPING-SETS/README.md) | 3 |
| 103 | [CROSS APPLY and OUTER APPLY (LATERAL Joins)](Day-103-CROSS-APPLY-and-OUTER-APPLY-LATERAL-Joins/README.md) | 3 |
| 104 | [Database Design: Keys, ER Diagrams and Normalization (1NF, 2NF, 3NF)](Day-104-Database-Design-Keys-ER-Diagrams-and-Normalization-1NF-2NF-3NF/README.md) | 3 |
| 105 | [Concurrency: Isolation Levels, Locks and Deadlocks](Day-105-Concurrency-Isolation-Levels-Locks-and-Deadlocks/README.md) | 3 |
| 106 | [JSON in SQL: Reading, Querying and Producing JSON](Day-106-JSON-in-SQL-Reading-Querying-and-Producing-JSON/README.md) | 3 |
| 107 | [Cursors and WHILE Loops vs. Set-Based SQL](Day-107-Cursors-and-WHILE-Loops-vs-Set-Based-SQL/README.md) | 3 |

---

Made with ❤️ by **Prasanna Kumar Pandey** · [github.com/prasanna-kumar-pandey](https://github.com/prasanna-kumar-pandey)
