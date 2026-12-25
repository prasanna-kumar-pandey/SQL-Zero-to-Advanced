# Day 016 · CREATE TABLE with Constraints

_Data Definition (DDL)_

## Syntax
```sql
CREATE TABLE TableName (
    Column1  DataType  [constraints],
    Column2  DataType  [constraints],
    ...,
    CONSTRAINT ConstraintName  ConstraintType (columns)
);
```

## Constraints: rules the database enforces
| Constraint | Rule | Example |
|------------|------|---------|
| `NOT NULL` | a value is required | `Name VARCHAR(50) NOT NULL` |
| `PRIMARY KEY` | unique + not null, one per table | `StudentID INT PRIMARY KEY` |
| `UNIQUE` | no duplicate values (one NULL allowed in SQL Server) | `Email VARCHAR(100) UNIQUE` |
| `DEFAULT` | value used when none is given | `JoinDate DATE DEFAULT GETDATE()` |
| `CHECK` | the value must satisfy a condition | `CHECK (Marks BETWEEN 0 AND 100)` |
| `FOREIGN KEY` | the value must exist in another table | `FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)` |
| `IDENTITY(seed, step)` | auto-numbering | `ID INT IDENTITY(1,1)` |

- Give constraints **names** (`CONSTRAINT PK_Students PRIMARY KEY (...)`): the error messages are clearer and you can drop them later.
- A foreign key can say what happens when the parent row is deleted: `ON DELETE CASCADE` (delete children too), `ON DELETE SET NULL`, or the default `NO ACTION` (refuse).
- `CREATE TABLE IF NOT EXISTS` is MySQL/PostgreSQL. In SQL Server: `IF OBJECT_ID('dbo.T') IS NULL CREATE TABLE ...` or `DROP TABLE IF EXISTS` first.

## Examples

### Example 1: A table with all common constraints  ([`example_1.sql`](example_1.sql))

```sql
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
```

### Example 2: Parent and child tables with a FOREIGN KEY  ([`example_2.sql`](example_2.sql))

```sql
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
```

### Example 3: IDENTITY auto-numbering  ([`example_3.sql`](example_3.sql))

```sql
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
```

## Practice

1. Create `Demo_Books(BookID, Title, Price, Stock)` with Price > 0 and Stock ≥ 0 checks.
2. Try inserting a row that breaks each constraint and read the error messages.
3. Create `Demo_Departments` and `Demo_Staff` linked by a foreign key with `ON DELETE CASCADE`.
4. Write the IDENTITY table of example 3 for MySQL (AUTO_INCREMENT).

---

[⬅ Day 015](../Day-015-Data-Types-in-SQL-Server/README.md) · [🏠 Home](../README.md) · [Day 017 ➡](../Day-017-ALTER-TABLE-Changing-a-Table-s-Structure/README.md)
