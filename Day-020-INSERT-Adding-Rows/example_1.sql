-- Day 020 · INSERT: Adding Rows — Insert one row and several rows
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Cities;
CREATE TABLE Demo_Cities (CityID INT PRIMARY KEY, City VARCHAR(50) NOT NULL, State VARCHAR(50), Population INT);

INSERT INTO Demo_Cities (CityID, City, State, Population)
VALUES (1, 'Kurukshetra', 'Haryana', 964655);

INSERT INTO Demo_Cities (CityID, City, State, Population)
VALUES (2, 'Satna', 'Madhya Pradesh', 2228935),
       (3, 'Pune', 'Maharashtra', 9429408);

SELECT * FROM Demo_Cities;
DROP TABLE Demo_Cities;
