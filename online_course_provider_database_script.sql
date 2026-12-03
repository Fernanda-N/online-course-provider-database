-- Database for an online course provider
-- for full execution use ctrl+a , alt+x
-- add a line and execute to see if that solves a simple error
-- might have to execute indiviual staements instead of one large portion 

create database if not exists ocp_courses;
use ocp_courses;

create table Employee (
employee_ID INT not NULL,
name VARCHAR (50) not NULL,
age INT,
department VARCHAR (50),
salary DECIMAL (6,2),
birthday DATE,
eligible_for_bonus BOOLEAN
);

create table if not exists Course (
course_id INT,
course_name VARCHAR (100),
description VARCHAR (255)
);

insert into Course
values
(1, 'Intro to SQL', 'An introductory course on SQL and data'),
(2, 'Intro to Python', 'A beginner friendly course on Python');

create table Instructor (
instructor_id INT,
instructor_name VARCHAR (100),
email VARCHAR (255)
);

insert into instructor
values
(1, 'Alison Johnson', 'a.johnson@example.com'),
(2, 'Bob McDonald', 'b.mcdonald@example.com');