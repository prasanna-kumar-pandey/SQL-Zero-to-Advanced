-- Day 020 · INSERT: Adding Rows — Leaving columns out: defaults and NULLs
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Users;
CREATE TABLE Demo_Users (
    UserID   INT PRIMARY KEY,
    Name     VARCHAR(50) NOT NULL,
    Role     VARCHAR(20) DEFAULT 'viewer',
    Phone    VARCHAR(15)
);
INSERT INTO Demo_Users (UserID, Name) VALUES (1, 'Kabir');            -- Role = viewer, Phone = NULL
INSERT INTO Demo_Users (UserID, Name, Role) VALUES (2, 'D''Souza', 'admin');   -- quote doubled
SELECT * FROM Demo_Users;
DROP TABLE Demo_Users;
