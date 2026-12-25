-- Day 104 · Database Design: Keys, ER Diagrams and Normalization (1NF, 2NF, 3NF) — The problem: one unnormalized table
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

DROP TABLE IF EXISTS nf_enrolment_raw;
CREATE TABLE nf_enrolment_raw (
    RollNo      INT,
    StudentName VARCHAR(40),
    HostelName  VARCHAR(30),
    HostelWarden VARCHAR(30),
    Courses     VARCHAR(100)          -- "EE301:Power Systems:Dr. Rao, EE305:Microgrids:Dr. Khanna"
);
INSERT INTO nf_enrolment_raw VALUES
    (1, 'Ankit', 'Kaveri', 'Mr. Sharma', 'EE301:Power Systems:Dr. Rao, EE305:Microgrids:Dr. Khanna'),
    (2, 'Bhavna', 'Ganga', 'Ms. Iyer', 'EE305:Microgrids:Dr. Khanna'),
    (3, 'Chetan', 'Kaveri', 'Mr. Sharma', 'EE301:Power Systems:Dr. Rao, CS210:Databases:Dr. Menon');
SELECT * FROM nf_enrolment_raw;
-- Problems: Courses is a list (breaks 1NF); course names and teachers repeat;
-- the warden is repeated for every student of a hostel (changing a warden means many updates).
