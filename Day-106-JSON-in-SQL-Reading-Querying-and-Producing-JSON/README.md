# Day 106 · JSON in SQL: Reading, Querying and Producing JSON

_Beyond the Basics_

## Why JSON in a database?
APIs, logs, apps and IoT devices send data as **JSON**. Modern databases can store JSON text in a column and query inside it. In SQL Server JSON is stored in `NVARCHAR(MAX)` (SQL Server 2025 and Azure SQL also have a native `JSON` type).

## Functions
| Function | Does |
|----------|------|
| `ISJSON(text)` | 1 if the text is valid JSON |
| `JSON_VALUE(json, '$.path')` | a **scalar** value (text, number) |
| `JSON_QUERY(json, '$.path')` | an **object or array** |
| `JSON_MODIFY(json, '$.path', value)` | returns the JSON with a value changed |
| `OPENJSON(json) WITH (...)` | turns a JSON array into **rows and columns** |
| `FOR JSON PATH` / `FOR JSON AUTO` | turns a query result **into JSON** |

## Paths
`$` is the whole document, `$.customer.city` a nested property, `$.items[0]` the first array element. Use `lax` (default, returns NULL when missing) or `strict` (raises an error).

## Good practice
- Keep JSON for **flexible or optional attributes**; columns you filter and join on often belong in normal columns.
- Add a `CHECK (ISJSON(col) = 1)` constraint.
- To index a JSON property, create a **computed column** with `JSON_VALUE` and index it.

## Other databases
PostgreSQL: `jsonb` type, operators `->`, `->>`, `@>`, functions `jsonb_array_elements`. MySQL: `JSON` type, `JSON_EXTRACT` / `->>`, `JSON_TABLE`.

## Examples

### Example 1: Reading values with JSON_VALUE and JSON_QUERY  ([`example_1.sql`](example_1.sql))

```sql
DROP TABLE IF EXISTS js_devices;
CREATE TABLE js_devices (device_id INT PRIMARY KEY, payload NVARCHAR(1000));
INSERT INTO js_devices VALUES
    (1, '{"type":"smart meter","site":{"building":"Hostel","floor":2},"readings":[4.2,4.8,5.1],"active":true}'),
    (2, '{"type":"inverter","site":{"building":"Workshop","floor":0},"readings":[12.5,13.0],"active":true}'),
    (3, '{"type":"smart meter","site":{"building":"Academic Block","floor":1},"readings":[],"active":false}');

SELECT device_id,
       JSON_VALUE(payload, '$.type')              AS device_type,
       JSON_VALUE(payload, '$.site.building')     AS building,
       CAST(JSON_VALUE(payload, '$.site.floor') AS INT) AS floor_no,
       JSON_VALUE(payload, '$.readings[0]')       AS first_reading,
       JSON_QUERY(payload, '$.readings')          AS all_readings
FROM js_devices;

-- Filter on a value inside the JSON
SELECT device_id, JSON_VALUE(payload, '$.site.building') AS building
FROM js_devices
WHERE JSON_VALUE(payload, '$.type') = 'smart meter';
```

### Example 2: OPENJSON: JSON array to rows, and ISJSON / JSON_MODIFY  ([`example_2.sql`](example_2.sql))

```sql
-- [SQL Server only]
DECLARE @order NVARCHAR(MAX) = N'{
  "order_id": 5001,
  "customer": "Ritika",
  "items": [
    {"product": "Solar panel", "qty": 2, "price": 14000},
    {"product": "Inverter",    "qty": 1, "price": 7500},
    {"product": "Cable 10 m",  "qty": 3, "price": 450}
  ]
}';

SELECT ISJSON(@order) AS is_valid;

-- One row per item
SELECT JSON_VALUE(@order, '$.order_id') AS order_id, i.product, i.qty, i.price, i.qty * i.price AS line_total
FROM OPENJSON(@order, '$.items')
     WITH (product VARCHAR(50) '$.product', qty INT '$.qty', price INT '$.price') AS i;

-- Change a value and add a new property
SELECT JSON_MODIFY(JSON_MODIFY(@order, '$.customer', 'Ritika S.'), '$.status', 'Paid') AS updated_json;

-- Keep only valid JSON in a table
CREATE TABLE #api_log (id INT IDENTITY, body NVARCHAR(MAX) CHECK (ISJSON(body) = 1));
INSERT INTO #api_log (body) VALUES (N'{"ok":true}');
-- INSERT INTO #api_log (body) VALUES (N'not json');   -- would fail the CHECK
DROP TABLE #api_log;
```

### Example 3: FOR JSON: turning query results into JSON  ([`example_3.sql`](example_3.sql))

```sql
-- [SQL Server only]
USE ShopDB;
GO
-- A flat array of objects
SELECT CustomerID AS id, FirstName AS name, Country AS country
FROM Customers
WHERE Country = 'India'
FOR JSON PATH;

-- Nested objects with dotted aliases, and a nested array with a subquery
SELECT c.CustomerID         AS [id],
       c.FirstName          AS [name],
       c.City               AS [address.city],
       c.Country            AS [address.country],
       (SELECT o.OrderID AS order_id, o.Sales AS sales
        FROM Orders AS o WHERE o.CustomerID = c.CustomerID
        FOR JSON PATH)      AS [orders]
FROM Customers AS c
WHERE c.CustomerID IN (1, 2)
FOR JSON PATH, ROOT('customers');
```

## Practice

1. Add a device with `"site":{"building":"Library"}` and no floor. What does `JSON_VALUE(payload, '$.site.floor')` return? And with `'strict $.site.floor'`?
2. Count devices per building using JSON_VALUE.
3. With OPENJSON, compute the total value of the order in example 2.
4. Produce JSON of every product with its category and price, grouped under ROOT('products').
5. Create a computed column `device_type AS JSON_VALUE(payload, '$.type')` and an index on it.

---

[⬅ Day 105](../Day-105-Concurrency-Isolation-Levels-Locks-and-Deadlocks/README.md) · [🏠 Home](../README.md) · [Day 107 ➡](../Day-107-Cursors-and-WHILE-Loops-vs-Set-Based-SQL/README.md)
