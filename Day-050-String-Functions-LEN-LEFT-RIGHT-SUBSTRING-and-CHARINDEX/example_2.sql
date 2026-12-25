-- Day 050 · String Functions: LEN, LEFT, RIGHT, SUBSTRING and CHARINDEX — Splitting an e-mail address
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

SELECT
    Email,
    CHARINDEX('@', Email)                                   AS AtPosition,
    LEFT(Email, CHARINDEX('@', Email) - 1)                  AS UserName,
    SUBSTRING(Email, CHARINDEX('@', Email) + 1, LEN(Email)) AS Domain
FROM (VALUES ('asha.rao@nitkkr.ac.in'), ('ravi@gmail.com'), ('kavya.iyer@shopdb.in')) AS t(Email);
