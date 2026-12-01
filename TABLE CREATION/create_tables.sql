
-- ==========================================
-- PROJECT: Student Course Management System
-- SECTION: Database and Table Creation
-- ==========================================

-- Create Database
CREATE DATABASE student_project;

-- Select Database
USE student_project;


-- ==========================================
-- 1. STUDENTS TABLE
-- ==========================================

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    admission_date DATE
);


-- ==========================================
-- 2. COURSES TABLE
-- ==========================================

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT,
    course_fee DECIMAL(10,2)
);


-- ==========================================
-- 3. ENROLLMENT TABLE
-- ==========================================

CREATE TABLE enrollment (
    enroll_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,

    UNIQUE(student_id, course_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);


-- ==========================================
-- 4. EXAMS TABLE
-- ==========================================

CREATE TABLE exams (
    exam_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT,
    exam_name VARCHAR(100),
    exam_date DATE,
    max_marks INT DEFAULT 100,

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);


-- ==========================================
-- 5. RESULTS TABLE
-- ==========================================

CREATE TABLE results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    exam_id INT,
    student_id INT,
    marks DECIMAL(5,2),
    grade CHAR(2),

    UNIQUE(exam_id, student_id),

    FOREIGN KEY (exam_id)
        REFERENCES exams(exam_id),

    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
);
