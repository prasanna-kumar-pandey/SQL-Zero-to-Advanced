-- Day 003 · SQL Commands: DDL, DML, DQL, DCL and TCL — DCL: giving and taking permissions
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] (needs a login called report_user; covered on Day 89)
GRANT SELECT ON Customers TO report_user;     -- may read the table
REVOKE SELECT ON Customers FROM report_user;  -- permission taken back
DENY DELETE ON Orders TO report_user;         -- explicitly forbidden
