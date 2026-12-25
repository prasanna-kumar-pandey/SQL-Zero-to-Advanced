-- Day 106 · JSON in SQL: Reading, Querying and Producing JSON — OPENJSON: JSON array to rows, and ISJSON / JSON_MODIFY
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
