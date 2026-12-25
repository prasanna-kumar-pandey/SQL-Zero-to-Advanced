-- Day 100 · AI for Translating Between Databases and Generating Sample Data — AI-generated sample data for practice
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

/* PROMPT: Create a table Students(StudentID, Name, Branch, CGPA, City) and insert 8 realistic
   rows including NULLs and a duplicate name, then show branch-wise statistics. */
DROP TABLE IF EXISTS Demo_StudentsAI;
CREATE TABLE Demo_StudentsAI (
    StudentID INT PRIMARY KEY,
    Name      VARCHAR(50) NOT NULL,
    Branch    VARCHAR(10),
    CGPA      DECIMAL(4, 2) CHECK (CGPA BETWEEN 0 AND 10),
    City      VARCHAR(50)
);
INSERT INTO Demo_StudentsAI VALUES
    (1, 'Aditya Verma', 'EE',  8.45, 'Kurukshetra'),
    (2, 'Sakshi Jain',  'CSE', 9.12, 'Jaipur'),
    (3, 'Rohit Yadav',  'ME',  6.80, NULL),
    (4, 'Aditya Verma', 'ECE', 7.95, 'Lucknow'),
    (5, 'Fatima Khan',  'EE',  NULL, 'Bhopal'),
    (6, 'Manpreet Kaur','CSE', 8.70, 'Ludhiana'),
    (7, 'Gaurav Mishra','EE',  7.10, 'Satna'),
    (8, 'Ananya Ghosh', NULL,  9.40, 'Kolkata');
SELECT COALESCE(Branch, 'Unknown') AS Branch, COUNT(*) AS Students, ROUND(AVG(CGPA), 2) AS AvgCGPA
FROM Demo_StudentsAI
GROUP BY Branch;
DROP TABLE Demo_StudentsAI;
