# Day 104 · Database Design: Keys, ER Diagrams and Normalization (1NF, 2NF, 3NF)

_Beyond the Basics_

## Designing before building
Before writing `CREATE TABLE`, designers draw an **ER (Entity–Relationship) diagram**:
- **Entities** become tables (Customer, Product, Order).
- **Attributes** become columns.
- **Relationships** become foreign keys:
  - **1 : N** (one customer, many orders) → the "many" table gets the foreign key.
  - **M : N** (orders and products, students and courses) → a **bridge (junction) table** with two foreign keys.
  - **1 : 1** → a foreign key with a UNIQUE constraint.

## Keys
| Key | Meaning |
|-----|---------|
| Candidate key | any column set that uniquely identifies a row |
| Primary key | the chosen candidate key |
| Natural key | a real-world value (email, roll number) |
| Surrogate key | an artificial number (IDENTITY), never changes |
| Composite key | more than one column (StudentID, CourseID) |
| Foreign key | points to a primary key in another table |

## Normalization: remove repetition step by step
Repeated data causes **anomalies**: update one copy and forget another (update anomaly), cannot add a course without a student (insert anomaly), delete the last student and lose the course (delete anomaly).

| Form | Rule | Typical fix |
|------|------|-------------|
| **1NF** | every cell holds one value, no repeating groups like `Phone1, Phone2` or "a,b,c" lists | one row per value |
| **2NF** | 1NF + every non-key column depends on the **whole** composite key | move columns that depend on part of the key to their own table |
| **3NF** | 2NF + no column depends on another **non-key** column (no transitive dependency) | move that column group to its own table |
| BCNF | every determinant is a candidate key | stricter 3NF |

Short rule for 3NF: *every column depends on the key, the whole key, and nothing but the key.*

## Denormalization
Warehouses (star schema, Project 1) **deliberately repeat** data in wide dimension tables to make reports fast. Normalize for transactions (OLTP), denormalize for analytics (OLAP).

## Examples

### Example 1: The problem: one unnormalized table  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: 1NF, 2NF and 3NF step by step  ([`example_2.sql`](example_2.sql))

```sql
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
```

### Example 3: Relationships in practice: 1:N, M:N and 1:1  ([`example_3.sql`](example_3.sql))

```sql
DROP TABLE IF EXISTS er_passports;
DROP TABLE IF EXISTS er_project_members;
DROP TABLE IF EXISTS er_projects;
DROP TABLE IF EXISTS er_people;
DROP TABLE IF EXISTS er_departments;
CREATE TABLE er_departments (dept_id INT PRIMARY KEY, dept_name VARCHAR(30) NOT NULL UNIQUE);
-- 1:N  one department has many people (FK on the "many" side)
CREATE TABLE er_people (person_id INT PRIMARY KEY, name VARCHAR(40) NOT NULL,
                        dept_id INT NOT NULL REFERENCES er_departments(dept_id));
-- M:N  people work on many projects, projects have many people (bridge table)
CREATE TABLE er_projects (project_id INT PRIMARY KEY, title VARCHAR(40));
CREATE TABLE er_project_members (person_id INT REFERENCES er_people(person_id),
                                 project_id INT REFERENCES er_projects(project_id),
                                 role VARCHAR(20),
                                 PRIMARY KEY (person_id, project_id));
-- 1:1  each person has at most one ID card (FK + UNIQUE)
CREATE TABLE er_passports (card_no VARCHAR(12) PRIMARY KEY,
                           person_id INT NOT NULL REFERENCES er_people(person_id),
                           CONSTRAINT uq_card_person UNIQUE (person_id));
INSERT INTO er_departments VALUES (1, 'Electrical'), (2, 'Computer');
INSERT INTO er_people VALUES (1, 'Isha', 1), (2, 'Jatin', 1), (3, 'Komal', 2);
INSERT INTO er_projects VALUES (10, 'Campus Microgrid'), (20, 'Attendance App');
INSERT INTO er_project_members VALUES (1, 10, 'Lead'), (2, 10, 'Member'), (3, 20, 'Lead'), (1, 20, 'Advisor');
INSERT INTO er_passports VALUES ('CARD-001', 1), ('CARD-002', 3);

SELECT pr.title, pe.name, m.role, d.dept_name
FROM er_project_members AS m
JOIN er_people AS pe ON m.person_id = pe.person_id
JOIN er_projects AS pr ON m.project_id = pr.project_id
JOIN er_departments AS d ON pe.dept_id = d.dept_id
ORDER BY pr.title, m.role;
```

## Practice

1. A table `Orders(OrderID, CustomerName, CustomerCity, Product1, Product2, Product3)` — list its problems and design 3NF tables for it.
2. Is ShopDB's `Orders` table in 3NF? Which column could be argued to break it (hint: `Sales` = Quantity × Price)?
3. Draw (on paper) the ER diagram of the Library project (Project 4) and mark every relationship as 1:N or M:N.
4. Design tables for a college: departments, teachers, students, courses, and which teacher teaches which course in which semester.
5. Name one situation where you would denormalize on purpose.

---

[⬅ Day 103](../Day-103-CROSS-APPLY-and-OUTER-APPLY-LATERAL-Joins/README.md) · [🏠 Home](../README.md) · [Day 105 ➡](../Day-105-Concurrency-Isolation-Levels-Locks-and-Deadlocks/README.md)
