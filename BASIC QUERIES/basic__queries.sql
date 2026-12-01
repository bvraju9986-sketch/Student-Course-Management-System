
-- ==========================================
-- PROJECT: Student Course Management System
-- SECTION: Basic SQL Queries
-- QUESTIONS: 1-8
-- ==========================================

USE student_project;


-- Q1. Display all student records

SELECT *
FROM students;


-- Q2. Display all available courses

SELECT *
FROM courses;


-- Q3. Find students aged above 21

SELECT name, age
FROM students
WHERE age > 21;


-- Q4. Display students from Bangalore

SELECT name
FROM students
WHERE city = 'Bangalore';


-- Q5. Find courses having more than 3 credits

SELECT course_name, credits
FROM courses
WHERE credits > 3;


-- Q6. Display students admitted after February 2024

SELECT name, admission_date
FROM students
WHERE admission_date > '2024-02-29';


-- Q7. Display courses with fees above ₹12,000

SELECT course_name, course_fee
FROM courses
WHERE course_fee > 12000;


-- Q8. Sort students alphabetically by name

SELECT name
FROM students
ORDER BY name ASC;
