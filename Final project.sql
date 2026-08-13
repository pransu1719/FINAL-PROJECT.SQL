CREATE DATABASE UniversityCourseManagement; 

USE UniversityCourseManagement;


1. deparment table:


CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Business Administration'),
(5, 'Information Technology');


+--------------+-------------------------+
| DepartmentID | DepartmentName          |
+--------------+-------------------------+
|            1 | Computer Science        |
|            2 | Mathematics             |
|            3 | Physics                 |
|            4 | Business Administration |
|            5 | Information Technology  |
+--------------+-------------------------+
2. students table:

CREATE TABLE students (
    studentsID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    BirthDate Date,
    EnrollmentDate Date
);

INSERT INTO Students
(StudentsID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'Janvi', 'Patel', 'janvi@email.com', '2002-05-15', '2022-08-01'),
(2, 'Ram', 'Shah', 'ram@email.com', '2001-09-20', '2023-01-15'),
(3, 'Priya', 'Patel', 'priya@email.com', '2003-03-10', '2021-07-20'),
(4, 'Krish', 'Mehta', 'krish@email.com', '2002-11-25', '2024-01-10'),
(5, 'David', 'Wilson', 'david@email.com', '2001-06-18', '2022-09-05'),
(6, 'Vishva', 'Shah', 'vishva@email.com', '2003-02-14', '2023-08-20'),
(7, 'Parth', 'Patel', 'parth@email.com', '2002-12-30', '2021-08-15'),
(8, 'Mahi', 'Mehta', 'mahi@email.com', '2003-07-12', '2024-02-01'),
(9, 'Bheem', 'Shah', 'bheem@email.com', '2001-10-05', '2022-08-10'),
(10, 'Hasti', 'Patel', 'hasti@email.com', '2002-04-22', '2023-01-20');


+------------+-----------+----------+------------------+------------+----------------+
| studentsID | FirstName | LastName | Email            | BirthDate  | EnrollmentDate |
+------------+-----------+----------+------------------+------------+----------------+
|          1 | Janvi     | Patel    | janvi@email.com  | 2002-05-15 | 2022-08-01     |
|          2 | Ram       | Shah     | ram@email.com    | 2001-09-20 | 2023-01-15     |
|          3 | Priya     | Patel    | priya@email.com  | 2003-03-10 | 2021-07-20     |
|          4 | Krish     | Mehta    | krish@email.com  | 2002-11-25 | 2024-01-10     |
|          5 | David     | Wilson   | david@email.com  | 2001-06-18 | 2022-09-05     |
|          6 | Vishva    | Shah     | vishva@email.com | 2003-02-14 | 2023-08-20     |
|          7 | Parth     | Patel    | parth@email.com  | 2002-12-30 | 2021-08-15     |
|          8 | Mahi      | Mehta    | mahi@email.com   | 2003-07-12 | 2024-02-01     |
|          9 | Bheem     | Shah     | bheem@email.com  | 2001-10-05 | 2022-08-10     |
|         10 | Hasti     | Patel    | hasti@email.com  | 2002-04-22 | 2023-01-20     |
+------------+-----------+----------+------------------+------------+----------------+


3. cources table:


CREATE TABLE course (
    courseID INT PRIMARY KEY,
    courseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Course
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(1, 'Introduction to SQL', 1, 4),
(2, 'Data Structures', 1, 4),
(3, 'Database Management', 1, 3),
(4, 'Mathematics', 2, 4),
(5, 'Physics', 3, 3),
(6, 'Business Management', 4, 3),
(7, 'Web Development', 5, 4),
(8, 'Python Programming', 5, 4),
(9, 'Computer Networks', 1, 3),
(10, 'Statistics', 2, 3);




+----------+---------------------+--------------+---------+
| courseID | courseName          | DepartmentID | Credits |
+----------+---------------------+--------------+---------+
|        1 | Introduction to SQL |            1 |       4 |
|        2 | Data Structures     |            1 |       4 |
|        3 | Database Management |            1 |       3 |
|        4 | Mathematics         |            2 |       4 |
|        5 | Physics             |            3 |       3 |
|        6 | Business Management |            4 |       3 |
|        7 | Web Development     |            5 |       4 |
|        8 | Python Programming  |            5 |       4 |
|        9 | Computer Networks   |            1 |       3 |
|       10 | Statistics          |            2 |       3 |
+----------+---------------------+--------------+---------+

4. instructor table:



CREATE TABLE instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Amit', 'Patel', 'amit.patel@email.com', 1),
(2, 'Neha', 'Shah', 'neha.shah@email.com', 2),
(3, 'Raj', 'Mehta', 'raj.mehta@email.com', 3),
(4, 'Pooja', 'Desai', 'pooja.desai@email.com', 4),
(5, 'Karan', 'Joshi', 'karan.joshi@email.com', 5);



+--------------+-----------+----------+-----------------------+--------------+
| InstructorID | FirstName | LastName | Email                 | DepartmentID |
+--------------+-----------+----------+-----------------------+--------------+
|            1 | Amit      | Patel    | amit.patel@email.com  |            1 |
|            2 | Neha      | Shah     | neha.shah@email.com   |            2 |
|            3 | Raj       | Mehta    | raj.mehta@email.com   |            3 |
|            4 | Pooja     | Desai    | pooja.desai@email.com |            4 |
|            5 | Karan     | Joshi    | karan.joshi@email.com |            5 |
+--------------+-----------+----------+-----------------------+--------------+

5. Enrollment table:



CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentsID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentsID) REFERENCES Students(StudentsID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);    

INSERT INTO Enrollments
(EnrollmentID, StudentsID, CourseID, EnrollmentDate)
VALUES
(1, 1, 1, '2022-08-01'),
(2, 1, 2, '2022-08-01'),
(3, 2, 1, '2023-01-15'),
(4, 2, 4, '2023-01-15'),
(5, 3, 2, '2021-07-20'),
(6, 3, 3, '2021-07-20'),
(7, 4, 5, '2024-01-10'),
(8, 4, 7, '2024-01-10'),
(9, 5, 1, '2022-09-05'),
(10, 5, 3, '2022-09-05'),
(11, 6, 8, '2023-08-20'),
(12, 6, 10, '2023-08-20'),
(13, 7, 2, '2021-08-15'),
(14, 7, 9, '2021-08-15'),
(15, 8, 7, '2024-02-01'),
(16, 8, 8, '2024-02-01'),
(17, 9, 1, '2022-08-10'),
(18, 9, 4, '2022-08-10'),
(19, 10, 3, '2023-01-20'),
(20, 10, 10, '2023-01-20');


+--------------+------------+----------+----------------+
| EnrollmentID | StudentsID | CourseID | EnrollmentDate |
+--------------+------------+----------+----------------+
|            1 |          1 |        1 | 2022-08-01     |
|            2 |          1 |        2 | 2022-08-01     |
|            3 |          2 |        1 | 2023-01-15     |
|            4 |          2 |        4 | 2023-01-15     |
|            5 |          3 |        2 | 2021-07-20     |
|            6 |          3 |        3 | 2021-07-20     |
|            7 |          4 |        5 | 2024-01-10     |
|            8 |          4 |        7 | 2024-01-10     |
|            9 |          5 |        1 | 2022-09-05     |
|           10 |          5 |        3 | 2022-09-05     |
|           11 |          6 |        8 | 2023-08-20     |
|           12 |          6 |       10 | 2023-08-20     |
|           13 |          7 |        2 | 2021-08-15     |
|           14 |          7 |        9 | 2021-08-15     |
|           15 |          8 |        7 | 2024-02-01     |
|           16 |          8 |        8 | 2024-02-01     |
|           17 |          9 |        1 | 2022-08-10     |
|           18 |          9 |        4 | 2022-08-10     |
|           19 |         10 |        3 | 2023-01-20     |
|           20 |         10 |       10 | 2023-01-20     |
+--------------+------------+----------+----------------+

QUERIES:





UPDATE Students
SET Email = 'janvi.updated@email.com'
WHERE StudentsID = 1;

SELECT *
FROM Students
WHERE StudentsID = 1;


DELETE FROM Enrollments
WHERE StudentsID = 10;

DELETE FROM Students
WHERE StudentsID = 10;

SELECT *
FROM Students;


+------------+-----------+----------+-------------------------+------------+----------------+
| studentsID | FirstName | LastName | Email                   | BirthDate  | EnrollmentDate |
+------------+-----------+----------+-------------------------+------------+----------------+
|          1 | Janvi     | Patel    | janvi.updated@email.com | 2002-05-15 | 2022-08-01     |
|          2 | Ram       | Shah     | ram@email.com           | 2001-09-20 | 2023-01-15     |
|          3 | Priya     | Patel    | priya@email.com         | 2003-03-10 | 2021-07-20     |
|          4 | Krish     | Mehta    | krish@email.com         | 2002-11-25 | 2024-01-10     |
|          5 | David     | Wilson   | david@email.com         | 2001-06-18 | 2022-09-05     |
|          6 | Vishva    | Shah     | vishva@email.com        | 2003-02-14 | 2023-08-20     |
|          7 | Parth     | Patel    | parth@email.com         | 2002-12-30 | 2021-08-15     |
|          8 | Mahi      | Mehta    | mahi@email.com          | 2003-07-12 | 2024-02-01     |
|          9 | Bheem     | Shah     | bheem@email.com         | 2001-10-05 | 2022-08-10     |
+------------+-----------+----------+-------------------------+------------+----------------+


SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';


+------------+-----------+----------+------------------+------------+----------------+
| studentsID | FirstName | LastName | Email            | BirthDate  | EnrollmentDate |
+------------+-----------+----------+------------------+------------+----------------+
|          2 | Ram       | Shah     | ram@email.com    | 2001-09-20 | 2023-01-15     |
|          4 | Krish     | Mehta    | krish@email.com  | 2002-11-25 | 2024-01-10     |
|          6 | Vishva    | Shah     | vishva@email.com | 2003-02-14 | 2023-08-20     |
|          8 | Mahi      | Mehta    | mahi@email.com   | 2003-07-12 | 2024-02-01     |
+------------+-----------+----------+------------------+------------+----------------+




SELECT 
    c.CourseID,
    c.CourseName,
    c.Credits
FROM Course c
JOIN Departments d
    ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


+----------+-------------+---------+
| CourseID | CourseName  | Credits |
+----------+-------------+---------+
|        4 | Mathematics |       4 |
|       10 | Statistics  |       3 |
+----------+-------------+---------+





SELECT
    c.CourseID,
    c.CourseName,
    COUNT(e.StudentsID) AS TotalStudents
FROM Course c
JOIN Enrollments e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentsID) <  5;


+----------+---------------------+---------------+
| CourseID | CourseName          | TotalStudents |
+----------+---------------------+---------------+
|        1 | Introduction to SQL |             4 |
|        2 | Data Structures     |             3 |
|        4 | Mathematics         |             2 |
|        3 | Database Management |             2 |
|        5 | Physics             |             1 |
|        7 | Web Development     |             2 |
|        8 | Python Programming  |             2 |
|       10 | Statistics          |             1 |
|        9 | Computer Networks   |             1 |
+----------+---------------------+---------------+




SELECT
    s.StudentsID,
    s.FirstName,
    s.LastName
FROM Students s
JOIN Enrollments e
    ON s.StudentsID = e.StudentsID
JOIN Course c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentsID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;


+------------+-----------+----------+
| StudentsID | FirstName | LastName |
+------------+-----------+----------+
|          1 | Janvi     | Patel    |
+------------+-----------+----------+


SELECT
    s.StudentsID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
JOIN Enrollments e
    ON s.StudentsID = e.StudentsID
JOIN Course c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentsID;


+------------+-----------+----------+---------------------+
| StudentsID | FirstName | LastName | CourseName          |
+------------+-----------+----------+---------------------+
|          1 | Janvi     | Patel    | Introduction to SQL |
|          1 | Janvi     | Patel    | Data Structures     |
|          2 | Ram       | Shah     | Introduction to SQL |
|          3 | Priya     | Patel    | Data Structures     |
|          5 | David     | Wilson   | Introduction to SQL |
|          7 | Parth     | Patel    | Data Structures     |
|          9 | Bheem     | Shah     | Introduction to SQL |
+------------+-----------+----------+---------------------+

SELECT
    AVG(Credits) AS AverageCredits
FROM Course;

SELECT
    i.InstructorID,
    i.FirstName,
    i.LastName,
    i.Email
FROM Instructors i
JOIN Departments d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


+--------------+-----------+----------+----------------------+
| InstructorID | FirstName | LastName | Email                |
+--------------+-----------+----------+----------------------+
|            1 | Amit      | Patel    | amit.patel@email.com |
+--------------+-----------+----------+----------------------+



SELECT
    d.DepartmentName,
    COUNT(DISTINCT e.StudentsID) AS TotalStudents
FROM Departments d
JOIN Course c
    ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;


+------------------------+---------------+
| DepartmentName         | TotalStudents |
+------------------------+---------------+
| Computer Science       |             6 |
| Mathematics            |             3 |
| Physics                |             1 |
| Information Technology |             3 |
+------------------------+---------------+



SELECT
    s.StudentsID,
    s.FirstName,
    s.LastName,
    c.CourseName,
    e.EnrollmentDate
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentsID = e.StudentsID
INNER JOIN Course c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentsID;


+------------+-----------+----------+---------------------+----------------+
| StudentsID | FirstName | LastName | CourseName          | EnrollmentDate |
+------------+-----------+----------+---------------------+----------------+
|          1 | Janvi     | Patel    | Introduction to SQL | 2022-08-01     |
|          1 | Janvi     | Patel    | Data Structures     | 2022-08-01     |
|          2 | Ram       | Shah     | Introduction to SQL | 2023-01-15     |
|          2 | Ram       | Shah     | Mathematics         | 2023-01-15     |
|          3 | Priya     | Patel    | Data Structures     | 2021-07-20     |
|          3 | Priya     | Patel    | Database Management | 2021-07-20     |
|          4 | Krish     | Mehta    | Physics             | 2024-01-10     |
|          4 | Krish     | Mehta    | Web Development     | 2024-01-10     |
|          5 | David     | Wilson   | Introduction to SQL | 2022-09-05     |
|          5 | David     | Wilson   | Database Management | 2022-09-05     |
|          6 | Vishva    | Shah     | Python Programming  | 2023-08-20     |
|          6 | Vishva    | Shah     | Statistics          | 2023-08-20     |
|          7 | Parth     | Patel    | Data Structures     | 2021-08-15     |
|          7 | Parth     | Patel    | Computer Networks   | 2021-08-15     |
|          8 | Mahi      | Mehta    | Web Development     | 2024-02-01     |
|          8 | Mahi      | Mehta    | Python Programming  | 2024-02-01     |
|          9 | Bheem     | Shah     | Introduction to SQL | 2022-08-10     |
|          9 | Bheem     | Shah     | Mathematics         | 2022-08-10     |
+------------+-----------+----------+---------------------+----------------+



SELECT
    s.StudentsID,
    s.FirstName,
    s.LastName,
    c.CourseName,
    e.EnrollmentDate
FROM Students s
LEFT JOIN Enrollments e
    ON s.StudentsID = e.StudentsID
LEFT JOIN Course c
    ON e.CourseID = c.CourseID
ORDER BY s.StudentsID;


+------------+-----------+----------+---------------------+----------------+
| StudentsID | FirstName | LastName | CourseName          | EnrollmentDate |
+------------+-----------+----------+---------------------+----------------+
|          1 | Janvi     | Patel    | Introduction to SQL | 2022-08-01     |
|          1 | Janvi     | Patel    | Data Structures     | 2022-08-01     |
|          2 | Ram       | Shah     | Introduction to SQL | 2023-01-15     |
|          2 | Ram       | Shah     | Mathematics         | 2023-01-15     |
|          3 | Priya     | Patel    | Data Structures     | 2021-07-20     |
|          3 | Priya     | Patel    | Database Management | 2021-07-20     |
|          4 | Krish     | Mehta    | Physics             | 2024-01-10     |
|          4 | Krish     | Mehta    | Web Development     | 2024-01-10     |
|          5 | David     | Wilson   | Introduction to SQL | 2022-09-05     |
|          5 | David     | Wilson   | Database Management | 2022-09-05     |
|          6 | Vishva    | Shah     | Python Programming  | 2023-08-20     |
|          6 | Vishva    | Shah     | Statistics          | 2023-08-20     |
|          7 | Parth     | Patel    | Data Structures     | 2021-08-15     |
|          7 | Parth     | Patel    | Computer Networks   | 2021-08-15     |
|          8 | Mahi      | Mehta    | Web Development     | 2024-02-01     |
|          8 | Mahi      | Mehta    | Python Programming  | 2024-02-01     |
|          9 | Bheem     | Shah     | Introduction to SQL | 2022-08-10     |
|          9 | Bheem     | Shah     | Mathematics         | 2022-08-10     |
+------------+-----------+----------+---------------------+----------------+



SELECT
    CourseID,
    CourseName
FROM Course
WHERE CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentsID) < 10
);

+----------+---------------------+
| CourseID | CourseName          |
+----------+---------------------+
|        1 | Introduction to SQL |
|        2 | Data Structures     |
|        3 | Database Management |
|        4 | Mathematics         |
|        5 | Physics             |
|        7 | Web Development     |
|        8 | Python Programming  |
|        9 | Computer Networks   |
|       10 | Statistics          |
+----------+---------------------+

SELECT CourseID
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentsID) < 10;

+----------+
| CourseID |
+----------+
|        1 |
|        2 |
|        3 |
|        4 |
|        5 |
|        7 |
|        8 |
|        9 |
|       10 |
+----------+

SELECT
    StudentsID,
    EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;


+------------+----------------+----------------+
| StudentsID | EnrollmentDate | EnrollmentYear |
+------------+----------------+----------------+
|          1 | 2022-08-01     |           2022 |
|          1 | 2022-08-01     |           2022 |
|          2 | 2023-01-15     |           2023 |
|          2 | 2023-01-15     |           2023 |
|          3 | 2021-07-20     |           2021 |
|          3 | 2021-07-20     |           2021 |
|          4 | 2024-01-10     |           2024 |
|          4 | 2024-01-10     |           2024 |
|          5 | 2022-09-05     |           2022 |
|          5 | 2022-09-05     |           2022 |
|          6 | 2023-08-20     |           2023 |
|          6 | 2023-08-20     |           2023 |
|          7 | 2021-08-15     |           2021 |
|          7 | 2021-08-15     |           2021 |
|          8 | 2024-02-01     |           2024 |
|          8 | 2024-02-01     |           2024 |
|          9 | 2022-08-10     |           2022 |
|          9 | 2022-08-10     |           2022 |
+------------+----------------+----------------+

SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS InstructorName,
    Email
FROM Instructors;

+--------------+----------------+-----------------------+
| InstructorID | InstructorName | Email                 |
+--------------+----------------+-----------------------+
|            1 | Amit Patel     | amit.patel@email.com  |
|            2 | Neha Shah      | neha.shah@email.com   |
|            3 | Raj Mehta      | raj.mehta@email.com   |
|            4 | Pooja Desai    | pooja.desai@email.com |
|            5 | Karan Joshi    | karan.joshi@email.com |
+--------------+----------------+-----------------------+

SELECT
    EnrollmentID,
    StudentsID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrollmentID
    ) AS RunningTotal
FROM Enrollments
ORDER BY EnrollmentDate, EnrollmentID;


+--------------+------------+----------+----------------+--------------+
| EnrollmentID | StudentsID | CourseID | EnrollmentDate | RunningTotal |
+--------------+------------+----------+----------------+--------------+
|            5 |          3 |        2 | 2021-07-20     |            1 |
|            6 |          3 |        3 | 2021-07-20     |            2 |
|           13 |          7 |        2 | 2021-08-15     |            3 |
|           14 |          7 |        9 | 2021-08-15     |            4 |
|            1 |          1 |        1 | 2022-08-01     |            5 |
|            2 |          1 |        2 | 2022-08-01     |            6 |
|           17 |          9 |        1 | 2022-08-10     |            7 |
|           18 |          9 |        4 | 2022-08-10     |            8 |
|            9 |          5 |        1 | 2022-09-05     |            9 |
|           10 |          5 |        3 | 2022-09-05     |           10 |
|            3 |          2 |        1 | 2023-01-15     |           11 |
|            4 |          2 |        4 | 2023-01-15     |           12 |
|           11 |          6 |        8 | 2023-08-20     |           13 |
|           12 |          6 |       10 | 2023-08-20     |           14 |
|            7 |          4 |        5 | 2024-01-10     |           15 |
|            8 |          4 |        7 | 2024-01-10     |           16 |
|           15 |          8 |        7 | 2024-02-01     |           17 |
|           16 |          8 |        8 | 2024-02-01     |           18 |
+--------------+------------+----------+----------------+--------------+

SELECT
    StudentsID,
    FirstName,
    LastName,
    EnrollmentDate,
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
|          1 | Janvi     | Patel    | 2022-08-01     | Senior        |
|          9 | Bheem     | Shah     | 2022-08-10     | Senior        |
|          5 | David     | Wilson   | 2022-09-05     | Junior        |
|          2 | Ram       | Shah     | 2023-01-15     | Junior        |
|          6 | Vishva    | Shah     | 2023-08-20     | Junior        |
|          4 | Krish     | Mehta    | 2024-01-10     | Junior        |
|          8 | Mahi      | Mehta    | 2024-02-01     | Junior        |
+------------+-----------+----------+----------------+---------------+
