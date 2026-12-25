-- Day 016 · CREATE TABLE with Constraints — A table with all common constraints
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Students;
CREATE TABLE Demo_Students (
    StudentID  INT           NOT NULL,
    FullName   VARCHAR(100)  NOT NULL,
    Email      VARCHAR(100)  UNIQUE,
    Branch     VARCHAR(20)   DEFAULT 'EE',
    Marks      INT           CHECK (Marks BETWEEN 0 AND 100),
    CONSTRAINT PK_Demo_Students PRIMARY KEY (StudentID)
);
INSERT INTO Demo_Students (StudentID, FullName, Email, Marks) VALUES (1, 'Asha Rao', 'asha@nitkkr.ac.in', 91);
SELECT * FROM Demo_Students;      -- Branch got the default 'EE'
DROP TABLE Demo_Students;
