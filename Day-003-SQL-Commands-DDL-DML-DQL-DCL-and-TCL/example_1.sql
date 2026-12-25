-- Day 003 · SQL Commands: DDL, DML, DQL, DCL and TCL — DDL and DML on a small table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- DDL: create a table
CREATE TABLE Demo_Students (
    StudentID INT PRIMARY KEY,
    Name      VARCHAR(50),
    Marks     INT
);
-- DML: add rows
INSERT INTO Demo_Students (StudentID, Name, Marks) VALUES (1, 'Asha', 88), (2, 'Ravi', 72);
-- DQL: read them
SELECT * FROM Demo_Students;
-- DML: change and delete
UPDATE Demo_Students SET Marks = 75 WHERE StudentID = 2;
DELETE FROM Demo_Students WHERE StudentID = 1;
SELECT * FROM Demo_Students;
-- DDL: remove the table
DROP TABLE Demo_Students;
