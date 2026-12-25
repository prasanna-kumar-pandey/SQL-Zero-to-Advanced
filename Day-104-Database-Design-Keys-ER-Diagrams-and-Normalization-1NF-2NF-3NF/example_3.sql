-- Day 104 · Database Design: Keys, ER Diagrams and Normalization (1NF, 2NF, 3NF) — Relationships in practice: 1:N, M:N and 1:1
-- Run: open in SSMS / Azure Data Studio and press Execute (F5)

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
