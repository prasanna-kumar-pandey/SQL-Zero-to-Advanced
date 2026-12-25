-- Day 057 · NULLIF: Turning Values into NULL — Cleaning placeholder and empty values
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    RawCity,
    NULLIF(TRIM(RawCity), '')                              AS CleanCity,
    COALESCE(NULLIF(NULLIF(TRIM(RawCity), ''), 'N/A'), 'Unknown') AS FinalCity
FROM (VALUES ('Delhi'), (''), ('   '), ('N/A'), (NULL)) AS t(RawCity);
