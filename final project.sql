create database final_project;

use final_project;


1. students table
create table students(
    studentID int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(50),
    birth_date date,
    enrolment_date date
);


INSERT INTO Students
(studentID, first_name, last_name, email, birth_date, enrolment_date)
VALUES
(1, 'Aarav', 'sharma', 'aaravsharma@email.com', '2001-09-15', '2020-06-01'),
(2, 'Himanshi', 'patel', 'himanshipatel@email.com', '2002-08-16', '2020-06-01'),
(3, 'Manshi', 'shihora', 'manshishihora@email.com', '2003-01-15', '2021-06-01'),
(4, 'Rudra', 'soni', 'rudrasoni@email.com', '2005-09-18', '2023-06-01'),
(5, 'Ayushi', 'parmar', 'ayushiparmar@email.com', '2009-05-10', '2025-06-01');







+-----------+------------+-----------+-------------------------+------------+----------------+
| studentID | first_name | last_name | email                   | birth_date | enrolment_date |
+-----------+------------+-----------+-------------------------+------------+----------------+
|         1 | Aarav      | sharma    | aaravsharma@email.com   | 2001-09-15 | 2020-06-01     |
|         2 | Himanshi   | patel     | himanshipatel@email.com | 2002-08-16 | 2020-06-01     |
|         3 | Manshi     | shihora   | manshishihora@email.com | 2003-01-15 | 2021-06-01     |
|         4 | Rudra      | soni      | rudrasoni@email.com     | 2005-09-18 | 2023-06-01     |
|         5 | Ayushi     | parmar    | ayushiparmar@email.com  | 2009-05-10 | 2025-06-01     |
+-----------+------------+-----------+-------------------------+------------+----------------+





2.cources table:



CREATE TABLE courses (
    courseID INT PRIMARY KEY,
    courseName VARCHAR(50),
    departmentID INT,
    credits INT,
    FOREIGN KEY (departmentID) REFERENCES departments(departmentID)
);

insert into courses (courseID, courseName, departmentID, credits) values
(101, 'introduction to sql', 1, 3),
(102, 'data structures', 1, 4),
(103, 'linear algebra', 2, 3),
(104, 'digital electronics', 3, 4),
(105, 'thermodynamics', 4, 3);








-- 3rd. Instructor table
create table instructors (
        instructorID int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(50),
    departmentID int,
    salary decimal (10,2),
    foreign key (departmentID) references departments(departmentID)
);

insert into instructors (instructorID, first_name, last_name, email, departmentID, salary) values
(1, 'rajesh', 'kumar', 'rajesh.kumar@univ.com', 1, 85000.00),
(2, 'priya', 'nair', 'priya.nair@univ.com', 2, 78000.00),
(3, 'amitabh', 'joshi', 'amitabh.joshi@univ.com', 3, 82000.00),
(4, 'sunita', 'deshmukh', 'sunita.deshmukh@univ.com', 4, 75000.00),
(5, 'vikram', 'iyer', 'vikram.iyer@univ.com', 5, 90000.00);

-- 4th. Enrollments table
create table enrollments (
        enrolmentID int primary key,
    studentID int,
    courseID int,
    enrolmentDate date,
    foreign key (studentID) references students(studentID),
    foreign key (courseID) references courses(courseID)
);

insert into enrollments (enrolmentID, studentID, courseID, enrolmentdate) values
(1, 1, 101, '2021-08-05'),
(2, 1, 102, '2021-08-05'),
(3, 2, 101, '2023-01-20'),
(4, 3, 103, '2020-08-10'),
(5, 4, 104, '2023-08-02');

-- 5th. Department table
create table departments (
        departmentID int primary key,
    department_name varchar(50)
);






