
USE student_project;


-- 1. VIEW: Display student names with their courses
CREATE OR REPLACE VIEW student_course_view AS
SELECT
    s.student_id,
    s.name,
    c.course_name,
    e.enroll_date
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;


-- Check the view
SELECT * FROM student_course_view;


-- 2. VIEW: Display student marks and examination details
CREATE OR REPLACE VIEW student_results_view AS
SELECT
    s.name,
    c.course_name,
    ex.exam_name,
    r.marks,
    r.grade
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
INNER JOIN exams ex
    ON r.exam_id = ex.exam_id
INNER JOIN courses c
    ON ex.course_id = c.course_id;


-- Check the view
SELECT * FROM student_results_view;


-- 3. STORED PROCEDURE: Get student details using student ID
DELIMITER //

CREATE PROCEDURE GetStudentDetails(IN input_student_id INT)
BEGIN
    SELECT *
    FROM students
    WHERE student_id = input_student_id;
END //

DELIMITER ;


-- Execute the procedure
CALL GetStudentDetails(1);


-- 4. TRIGGER: Prevent marks greater than 100
DELIMITER //

CREATE TRIGGER check_marks_before_insert
BEFORE INSERT ON results
FOR EACH ROW
BEGIN
    IF NEW.marks < 0 OR NEW.marks > 100 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Marks must be between 0 and 100';
    END IF;
END //

DELIMITER ;
