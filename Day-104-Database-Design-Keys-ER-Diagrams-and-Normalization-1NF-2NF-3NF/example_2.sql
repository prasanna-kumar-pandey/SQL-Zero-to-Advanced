-- Day 104 · Database Design: Keys, ER Diagrams and Normalization (1NF, 2NF, 3NF) — 1NF, 2NF and 3NF step by step
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

-- 1NF: one value per cell -> one row per student and course
DROP TABLE IF EXISTS nf_1nf;
CREATE TABLE nf_1nf (RollNo INT, StudentName VARCHAR(40), HostelName VARCHAR(30), HostelWarden VARCHAR(30),
                     CourseCode VARCHAR(10), CourseName VARCHAR(40), Teacher VARCHAR(30),
                     PRIMARY KEY (RollNo, CourseCode));
INSERT INTO nf_1nf VALUES
    (1, 'Ankit', 'Kaveri', 'Mr. Sharma', 'EE301', 'Power Systems', 'Dr. Rao'),
    (1, 'Ankit', 'Kaveri', 'Mr. Sharma', 'EE305', 'Microgrids', 'Dr. Khanna'),
    (2, 'Bhavna', 'Ganga', 'Ms. Iyer', 'EE305', 'Microgrids', 'Dr. Khanna'),
    (3, 'Chetan', 'Kaveri', 'Mr. Sharma', 'EE301', 'Power Systems', 'Dr. Rao'),
    (3, 'Chetan', 'Kaveri', 'Mr. Sharma', 'CS210', 'Databases', 'Dr. Menon');

-- 2NF: StudentName/Hostel depend only on RollNo, CourseName/Teacher only on CourseCode
--      (parts of the key) -> separate tables; the bridge table keeps only the full key.
-- 3NF: HostelWarden depends on HostelName (a non-key column) -> its own table.
DROP TABLE IF EXISTS nf_enrolments;
DROP TABLE IF EXISTS nf_students;
DROP TABLE IF EXISTS nf_courses;
DROP TABLE IF EXISTS nf_hostels;
CREATE TABLE nf_hostels  (HostelName VARCHAR(30) PRIMARY KEY, Warden VARCHAR(30));
CREATE TABLE nf_students (RollNo INT PRIMARY KEY, StudentName VARCHAR(40),
                          HostelName VARCHAR(30) REFERENCES nf_hostels(HostelName));
CREATE TABLE nf_courses  (CourseCode VARCHAR(10) PRIMARY KEY, CourseName VARCHAR(40), Teacher VARCHAR(30));
CREATE TABLE nf_enrolments (RollNo INT REFERENCES nf_students(RollNo),
                            CourseCode VARCHAR(10) REFERENCES nf_courses(CourseCode),
                            PRIMARY KEY (RollNo, CourseCode));

INSERT INTO nf_hostels  SELECT DISTINCT HostelName, HostelWarden FROM nf_1nf;
INSERT INTO nf_students SELECT DISTINCT RollNo, StudentName, HostelName FROM nf_1nf;
INSERT INTO nf_courses  SELECT DISTINCT CourseCode, CourseName, Teacher FROM nf_1nf;
INSERT INTO nf_enrolments SELECT RollNo, CourseCode FROM nf_1nf;

-- A warden changes: ONE row to update instead of one per student
UPDATE nf_hostels SET Warden = 'Mr. Gill' WHERE HostelName = 'Kaveri';

-- Joins rebuild the original view of the data whenever it is needed
SELECT s.RollNo, s.StudentName, h.HostelName, h.Warden, c.CourseCode, c.CourseName, c.Teacher
FROM nf_enrolments AS e
JOIN nf_students AS s ON e.RollNo = s.RollNo
JOIN nf_hostels  AS h ON s.HostelName = h.HostelName
JOIN nf_courses  AS c ON e.CourseCode = c.CourseCode
ORDER BY s.RollNo, c.CourseCode;
