-- Day 021 · INSERT ... SELECT and SELECT INTO: Copying Data — Copy a subset into an existing table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_IndianCustomers;
CREATE TABLE Demo_IndianCustomers (CustomerID INT, FullName VARCHAR(101), City VARCHAR(50));

INSERT INTO Demo_IndianCustomers (CustomerID, FullName, City)
SELECT CustomerID, CONCAT(FirstName, ' ', LastName), City
FROM Customers
WHERE Country = 'India';

SELECT * FROM Demo_IndianCustomers;
DROP TABLE Demo_IndianCustomers;
