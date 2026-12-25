-- Day 106 · JSON in SQL: Reading, Querying and Producing JSON — Reading values with JSON_VALUE and JSON_QUERY
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
