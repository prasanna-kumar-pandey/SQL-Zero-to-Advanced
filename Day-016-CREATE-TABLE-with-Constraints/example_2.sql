-- Day 016 · CREATE TABLE with Constraints — Parent and child tables with a FOREIGN KEY
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS Demo_Enrolments;
DROP TABLE IF EXISTS Demo_Courses;
CREATE TABLE Demo_Courses (
    CourseID   INT PRIMARY KEY,
    Title      VARCHAR(100) NOT NULL
);
CREATE TABLE Demo_Enrolments (
    EnrolID    INT PRIMARY KEY,
    StudentName VARCHAR(50) NOT NULL,
    CourseID   INT NOT NULL,
    CONSTRAINT FK_Enrol_Course FOREIGN KEY (CourseID) REFERENCES Demo_Courses(CourseID)
);
INSERT INTO Demo_Courses VALUES (1, 'Power Systems'), (2, 'Microgrids');
INSERT INTO Demo_Enrolments VALUES (10, 'Ravi', 1), (11, 'Neha', 2);
-- INSERT INTO Demo_Enrolments VALUES (12, 'Kabir', 99);  -- fails: course 99 does not exist
SELECT * FROM Demo_Enrolments;
DROP TABLE Demo_Enrolments;
DROP TABLE Demo_Courses;
