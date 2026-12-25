-- Day 048 · String Functions: CONCAT, UPPER, LOWER — UPPER, LOWER and proper case
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    UPPER(City)                                              AS CityUpper,
    LOWER(Country)                                           AS CountryLower,
    CONCAT(LOWER(FirstName), '@shopdb.in')                   AS Email,
    CONCAT(UPPER(LEFT('kURUKSHETRA', 1)), LOWER(SUBSTRING('kURUKSHETRA', 2, 50))) AS ProperCase
FROM Customers;
