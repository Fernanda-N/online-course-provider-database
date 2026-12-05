-- =========================================
-- ONLINE COURSE PROVIDER DATABASE
-- =========================================

CREATE DATABASE IF NOT EXISTS 2_ocp;
USE 2_ocp;

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    instructor_id INT NOT NULL,

    CONSTRAINT fk_course_instructor
    FOREIGN KEY (instructor_id)
    REFERENCES Instructor(instructor_id)
);

INSERT INTO Employee
(employee_id, first_name, last_name, email)
VALUES
(1, 'John', 'Smith', 'john.smith@example.com'),
(2, 'Sarah', 'Jones', 'sarah.jones@example.com'),
(3, 'David', 'Brown', 'david.brown@example.com');

INSERT INTO Instructor
(instructor_id, instructor_name, email)
VALUES
(1, 'Alison Johnson', 'a.johnson@example.com'),
(2, 'Bob McDonald', 'b.mcdonald@example.com');

INSERT INTO Course
(course_id, course_name, description, instructor_id)
VALUES
(1, 'Intro to SQL', 'An introductory course on SQL and data', 1),
(2, 'Intro to Python', 'A beginner friendly course on Python', 2);
