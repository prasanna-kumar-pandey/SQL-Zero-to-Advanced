# Day 002 · What is a Database: Types, Tables, Rows, Columns and Keys

_Introduction_

## Types of databases
| Type | How data is stored | Examples | Good for |
|------|--------------------|----------|----------|
| **Relational (SQL)** | tables of rows and columns, linked by keys | SQL Server, MySQL, PostgreSQL, Oracle, SQLite | most business data: orders, banking, HR |
| **Key-Value** | a key and its value | Redis, DynamoDB | caching, sessions |
| **Document** | JSON-like documents | MongoDB, Couchbase | flexible app data, catalogues |
| **Column-family / wide-column** | data stored by column groups | Cassandra, HBase | huge write-heavy data |
| **Graph** | nodes and relationships | Neo4j | social networks, recommendations |
| **Data warehouse / columnar (analytics)** | relational, stored column by column | Snowflake, BigQuery, Redshift, Synapse | analytics on billions of rows |

The non-relational types are together called **NoSQL**. This course is about **relational databases**.

## The parts of a relational database
- **Server** → hosts many **databases** → each database has **schemas** (folders, e.g. `dbo`, `Sales`) → schemas contain **tables** (and views, procedures …).
- A **table** stores one kind of thing (customers, orders).
  - **Column** (field): one attribute, with a **data type** (`INT`, `VARCHAR`, `DATE`).
  - **Row** (record): one item, e.g. one customer.
  - **Cell**: one value at a row and column. A missing value is **NULL**.

## Keys
| Key | Meaning |
|-----|---------|
| **Primary key (PK)** | a column (or columns) that **uniquely identifies each row** and is never NULL: `CustomerID` |
| **Foreign key (FK)** | a column that points to the primary key of **another** table: `Orders.CustomerID` → `Customers.CustomerID` |
| **Unique key** | values must be unique, but it is not the main identifier (e.g. Email) |
| **Composite key** | a key made of more than one column |

## Relationships
- **One-to-many** (most common): one customer → many orders.
- **One-to-one**: one employee → one employee badge.
- **Many-to-many**: students ↔ courses, solved with a third "link" table (Enrolments).

## Examples

### Example 1: Rows, columns and the primary key  ([`example_1.sql`](example_1.sql))

```sql
-- Each row is one product; ProductID is the primary key (unique for every row)
SELECT ProductID, ProductName, Category, Price
FROM Products;
```

### Example 2: A foreign key links two tables  ([`example_2.sql`](example_2.sql))

```sql
-- Orders.CustomerID points to Customers.CustomerID
-- Here we just look at both tables side by side (joins come on Day 34)
SELECT OrderID, CustomerID, ProductID, Sales
FROM Orders;

SELECT CustomerID, FirstName
FROM Customers;
```

### Example 3: NULL means "no value"  ([`example_3.sql`](example_3.sql))

```sql
-- Sara has no LastName, Rahul and Lukas have no Score: those cells are NULL
SELECT CustomerID, FirstName, LastName, Score
FROM Customers;
```

## Practice

1. Which type of database would you choose for (a) a bank, (b) a friends network, (c) a shopping cart cache?
2. In ShopDB, which column is the primary key of Employees? Which column of Employees is a foreign key to the same table?
3. Draw the relationship between Customers, Orders and Products. Which side is "many"?
4. How would you store "students take many courses, a course has many students"?

---

[⬅ Day 001](../Day-001-What-is-SQL-and-Why-Learn-It/README.md) · [🏠 Home](../README.md) · [Day 003 ➡](../Day-003-SQL-Commands-DDL-DML-DQL-DCL-and-TCL/README.md)
