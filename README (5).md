<div align="center">

# -- ! University Course Management — Relational Database Management System ! --
### *A Multi-Table SQL Project for Student, Course, Instructor & Enrollment Data Analysis*

[![SQL](https://img.shields.io/badge/SQL-Queries-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![MySQL](https://img.shields.io/badge/MySQL-Database-00758F?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![DDL](https://img.shields.io/badge/DDL-Schema%20Design-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://dev.mysql.com/doc/)
[![Joins](https://img.shields.io/badge/Joins-INNER%20%2F%20LEFT-4CAF50?style=for-the-badge&logo=sqlite&logoColor=white)](https://dev.mysql.com/doc/)
[![Window Functions](https://img.shields.io/badge/Window%20Functions-COUNT%20OVER-9C27B0?style=for-the-badge&logo=googleanalytics&logoColor=white)](https://dev.mysql.com/doc/)
[![Aggregate & Date Functions](https://img.shields.io/badge/Functions-Aggregate%20%2F%20Date-E91E63?style=for-the-badge&logo=airtable&logoColor=white)](https://dev.mysql.com/doc/)

<br/>

> *"A university runs on relationships — between students, courses, instructors, and departments. This project models exactly that."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [🧱 Schema Design — `UniversityCourseManagement`](#-schema-design--universitycoursemanagement)
- [🖥️ Example Query Output](#️-example-query-output)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)
- [🙏 Acknowledgements](#-acknowledgements)

---

## 📌 Overview

**University Course Management** is a relational database project built entirely in raw SQL that models a real-world university system. It defines five interconnected tables — **Departments**, **Students**, **Course**, **Instructors**, and **Enrollments** — and walks through joins, aggregation, subqueries, updates/deletes, date logic, and window functions to turn raw academic records into usable insight.

This project is designed to:
- Demonstrate how to design a relational schema with **primary/foreign key** relationships across five linked tables
- Practice **INNER JOIN** and **LEFT JOIN** to combine students, courses, instructors, and departments
- Apply **aggregate functions** (`COUNT()`, `AVG()`) with `GROUP BY` / `HAVING` to summarize enrollment and credit data
- Use **subqueries** to filter courses by enrollment thresholds
- Perform **DML operations** — `UPDATE` and `DELETE` — and verify results with follow-up `SELECT` queries
- Use **date functions** (`YEAR()`, `DATE_SUB()`, `CURDATE()`) to extract enrollment years and classify students
- Apply **window functions** (`COUNT() OVER`) for a running enrollment total
- Use **CASE statements** to categorize students as `Senior` or `Junior` based on enrollment date

---

## 🎯 Problem Statement

> **Objective:** Design and implement a relational database named `UniversityCourseManagement` that tracks departments, students, courses, instructors, and enrollments — then write SQL queries that join, filter, update, and analyze the data to answer real academic-administration questions.

| 📂 Feature | 📄 Type | 🔍 Description |
|------------|---------|----------------|
| Department Management | Core | Store department names and IDs |
| Student Management | Core | Store student name, email, birth date, and enrollment date |
| Course Management | Core | Track course name, credits, and owning department |
| Instructor Records | Core | Maintain instructor name, email, and department assignment |
| Enrollment Tracking | Core | Link students to courses with an enrollment date |
| Join Analysis | Core | Combine student, course, instructor, and department data |
| Aggregate Reporting | Core | Count students per course/department, average credits |
| Data Maintenance | Core | `UPDATE` student emails, `DELETE` students & their enrollments |
| Date & Conditional Logic | Core | Enrollment-year extraction and Senior/Junior classification |
| Window Functions | Core | Running total of enrollments over time |

The goal is to demonstrate **practical SQL data management** — from schema design to reporting and record maintenance — entirely through hand-written SQL.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🗄️ **Five Linked Tables** | `Departments`, `Students`, `Course`, `Instructors`, and `Enrollments`, connected via foreign keys |
| 🔗 **Join Coverage** | `INNER JOIN` and `LEFT JOIN` used to combine students, courses, instructors, and departments |
| 🔍 **Aggregate Subqueries** | Courses filtered by enrollment count using `GROUP BY` / `HAVING` inside a subquery |
| ✏️ **DML Operations** | `UPDATE` to change a student's email; `DELETE` to remove a student and their enrollments |
| 📅 **Date Functions** | `YEAR()` to extract enrollment year; `DATE_SUB()` + `CURDATE()` to compute student tenure |
| 📊 **Window Functions** | `COUNT() OVER (ORDER BY EnrollmentDate, EnrollmentID)` for a running enrollment total |
| 🧮 **CASE-Based Categorization** | Students classified as `Senior` or `Junior` based on how long ago they enrolled |
| 📈 **Grouped Reporting** | Student counts per course and per department, plus average course credits |

---

## 🏗️ Project Structure

```
📦 university-course-management/
│
├── 🗃️ Final_project.sql      ← Full SQL script: schema creation + queries
│
└── 📄 README.md              ← Project documentation
```

---

## 🔄 Project Workflow

```
Start
  │
  ▼
┌───────────────────────────┐
│  CREATE DATABASE          │  UniversityCourseManagement
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Departments  │
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Students     │
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Course       │──FK──▶ Departments.DepartmentID
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Instructors  │──FK──▶ Departments.DepartmentID
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────┐
│  CREATE TABLE Enrollments  │──FK──▶ Students.StudentsID
│                            │──FK──▶ Course.CourseID
└─────────────┬─────────────┘
              │
              ▼
┌───────────────────────────────────────────────────────────┐
│   JOINS → AGGREGATES/SUBQUERIES → UPDATE/DELETE →            │
│   DATE FUNCTIONS → WINDOW FUNCTIONS → CASE CATEGORIZATION   │
└─────────────────────────────┬───────────────────────────────┘
                               │
                               ▼
                      Reporting Queries
        (enrollment counts, running totals, student status)
                               │
                               ▼
                             Done ✅
```

---

## 🧱 Schema Design — `UniversityCourseManagement`

The database contains five tables, with `Course` and `Instructors` linked to `Departments`, and `Enrollments` linking `Students` to `Course`:

```sql
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Students (
    StudentsID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentsID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentsID) REFERENCES Students(StudentsID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);
```

| Table | Primary Key | Foreign Key(s) | Purpose |
|-------|-------------|-----------------|---------|
| 🏢 **Departments** | `DepartmentID` | — | Stores department names (CS, Maths, Physics, etc.) |
| 🎓 **Students** | `StudentsID` | — | Stores student name, email, birth date, and enrollment date |
| 📘 **Course** | `CourseID` | `DepartmentID → Departments` | Tracks course name, credits, and owning department |
| 🧑‍🏫 **Instructors** | `InstructorID` | `DepartmentID → Departments` | Stores instructor name, email, and department |
| 🧾 **Enrollments** | `EnrollmentID` | `StudentsID → Students`, `CourseID → Course` | Links each student to the courses they've taken |

| Concept | Where it's used |
|---------|-----------------|
| 🔑 **Primary Keys** | Every table has a dedicated `INT PRIMARY KEY` |
| 🔗 **Foreign Keys** | `Course.DepartmentID`, `Instructors.DepartmentID` → `Departments`; `Enrollments.StudentsID` → `Students`; `Enrollments.CourseID` → `Course` |
| 📅 **Date Handling** | `BirthDate` / `EnrollmentDate` use the `DATE` type; parsed with `YEAR()`, compared with `DATE_SUB()` / `CURDATE()` |
| ✏️ **DML** | `UPDATE Students` to correct an email; `DELETE` cascade-style removal from `Enrollments` then `Students` |
| 📊 **Window Functions** | `COUNT() OVER (ORDER BY EnrollmentDate, EnrollmentID)` for a running enrollment total |
| 🧮 **CASE Logic** | Student status (`Senior` / `Junior`) based on enrollment date vs. a 4-year cutoff |

---

## 🖥️ Example Query Output

```sql
-- INNER JOIN: Students matched with their enrolled Courses
SELECT s.StudentsID, s.FirstName, s.LastName, c.CourseName, e.EnrollmentDate
FROM Students s
INNER JOIN Enrollments e ON s.StudentsID = e.StudentsID
INNER JOIN Course c ON e.CourseID = c.CourseID
ORDER BY s.StudentsID;

+------------+-----------+----------+----------------------+----------------+
| StudentsID | FirstName | LastName | CourseName           | EnrollmentDate |
+------------+-----------+----------+----------------------+----------------+
|          1 | Janvi     | Patel    | Introduction to SQL  | 2022-08-01     |
|          1 | Janvi     | Patel    | Data Structures      | 2022-08-01     |
|          2 | Ram       | Shah     | Introduction to SQL  | 2023-01-15     |
+------------+-----------+----------+----------------------+----------------+

-- Subquery: Courses with fewer than 10 enrolled students
SELECT CourseID, CourseName
FROM Course
WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentsID) < 10
);

+----------+----------------------+
| CourseID | CourseName           |
+----------+----------------------+
|        1 | Introduction to SQL  |
|        2 | Data Structures      |
+----------+----------------------+

-- Window Function: Running total of enrollments over time
SELECT EnrollmentID, StudentsID, CourseID, EnrollmentDate,
       COUNT(*) OVER (ORDER BY EnrollmentDate, EnrollmentID) AS RunningTotal
FROM Enrollments
ORDER BY EnrollmentDate, EnrollmentID;

+--------------+------------+----------+----------------+--------------+
| EnrollmentID | StudentsID | CourseID | EnrollmentDate | RunningTotal |
+--------------+------------+----------+----------------+--------------+
|            5 |          3 |        2 | 2021-07-20     |            1 |
|            6 |          3 |        3 | 2021-07-20     |            2 |
+--------------+------------+----------+----------------+--------------+

-- CASE: Student status categorization
SELECT StudentsID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
           THEN 'Senior'
           ELSE 'Junior'
       END AS StudentStatus
FROM Students
ORDER BY EnrollmentDate;

+------------+-----------+----------+----------------+---------------+
| StudentsID | FirstName | LastName | EnrollmentDate | StudentStatus |
+------------+-----------+----------+----------------+---------------+
|          3 | Priya     | Patel    | 2021-07-20     | Senior        |
|          7 | Parth     | Patel    | 2021-08-15     | Senior        |
+------------+-----------+----------+----------------+---------------+
```

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🗄️ **MySQL** | 8.0+ | Relational database engine used to run the schema and queries |
| 🐬 **SQL (DDL)** | Standard | `CREATE DATABASE`, `CREATE TABLE`, `FOREIGN KEY` constraints |
| 🧾 **SQL (DML)** | Standard | `INSERT`, `SELECT`, `UPDATE`, `DELETE` across all five tables |
| 🔗 **Joins** | Standard | `INNER JOIN`, `LEFT JOIN` |
| 🔍 **Subqueries** | Standard | `HAVING COUNT()` comparisons for course enrollment thresholds |
| 📅 **Date Functions** | Built-in | `YEAR()`, `DATE_SUB()`, `CURDATE()` |
| 📊 **Window Functions** | Built-in | `COUNT() OVER (...)` |
| 🧮 **CASE Expressions** | Standard | Senior/Junior student status categorization |
| 📈 **Aggregate Functions** | Built-in | `COUNT()`, `AVG()` with `GROUP BY` / `HAVING` |

---

## 📈 Results & Insights

Running the script end-to-end produces:

- ✅ **Relational Schema** — `Course`, `Instructors`, and `Enrollments` correctly linked via foreign keys
- 🔗 **Join Coverage** — inner and left join behavior demonstrated across students, courses, and enrollments
- 🔍 **Threshold Filtering** — subqueries isolate under-enrolled courses using `GROUP BY` / `HAVING`
- ✏️ **Safe Data Maintenance** — email updates and cascaded student deletion verified with follow-up `SELECT`s
- 📅 **Date-Driven Logic** — enrollment years extracted and student tenure computed against the current date
- 📊 **Analytical Ranking** — running enrollment totals computed via window functions
- 🧮 **Business Categorization** — students segmented into `Senior` / `Junior` based on enrollment history
- 📈 **Departmental Reporting** — student counts per course/department and average course credits

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🔗 **Referential Integrity** | Foreign keys tie every course, instructor, and enrollment to a valid department/student |
| 📚 **Educational** | Covers joins, subqueries, DML, date functions, window functions, and `CASE` logic in one script |
| 🧾 **Real-World Modeling** | Mirrors a simple university academic records and enrollment backend |
| 📊 **Analytical Depth** | Window functions (`COUNT() OVER`) go beyond basic CRUD into reporting |
| 🧪 **Extensible** | Easy to add more tables (e.g. `Grades`, `Semesters`) or additional transformation queries |

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

```
MIT License — Free to use, modify, and distribute with attribution.
```

---

## 👤 Author

<div align="center">

### Your Name

[![GitHub](https://img.shields.io/badge/GitHub-YourUsername-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/YourUsername)

> *"Every enrollment tells a story — joins and subqueries just help you read it."*

**🎓 Role:** SQL Developer | Programming Enthusiast \
**📍 Location:** India \
**🛠️ Skills:** SQL · MySQL · Joins & Subqueries · Data Management & Window Functions

</div>

---

## 🙏 Acknowledgements

Special thanks to the following resources and communities that made this project possible:

- 📚 [MySQL Official Documentation](https://dev.mysql.com/doc/) — Official MySQL reference
- 📚 [MySQL Date and Time Functions](https://dev.mysql.com/doc/refman/8.0/en/date-and-time-functions.html) — Reference for `YEAR()`, `DATE_SUB()`, `CURDATE()`
- 📊 [MySQL Window Functions](https://dev.mysql.com/doc/refman/8.0/en/window-functions.html) — Reference for `COUNT() OVER`
- 🔍 [MySQL Subqueries](https://dev.mysql.com/doc/refman/8.0/en/subqueries.html) — Reference for `HAVING` and correlated filtering
- 💬 [Stack Overflow Community](https://stackoverflow.com/) — Problem-solving support

---

<div align="center">

---

*Made with ❤️ and Foreign Keys — Last updated: 13 August, 2026*

</div>
