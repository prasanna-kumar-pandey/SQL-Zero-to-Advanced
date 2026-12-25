-- Day 016 · CREATE TABLE with Constraints — IDENTITY auto-numbering
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- [SQL Server only] IDENTITY and GETDATE() defaults
DROP TABLE IF EXISTS Demo_Tickets;
CREATE TABLE Demo_Tickets (
    TicketID   INT IDENTITY(1, 1) PRIMARY KEY,   -- 1, 2, 3 ... generated automatically
    Issue      VARCHAR(200) NOT NULL,
    CreatedAt  DATETIME2 DEFAULT SYSDATETIME()
);
INSERT INTO Demo_Tickets (Issue) VALUES ('Meter not working'), ('Bill too high');
SELECT * FROM Demo_Tickets;
SELECT SCOPE_IDENTITY() AS LastTicketID;
DROP TABLE Demo_Tickets;
