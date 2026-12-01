
USE student_project;


-- 1. Create an index on student name
CREATE INDEX idx_student_name
ON students(name);


-- 2. Create an index on student city
CREATE INDEX idx_student_city
ON students(city);


-- 3. Create an index on course name
CREATE INDEX idx_course_name
ON courses(course_name);


-- 4. Create an index on enrollment student ID
CREATE INDEX idx_enrollment_student
ON enrollment(student_id);


-- 5. Create an index on results marks
CREATE INDEX idx_results_marks
ON results(marks);


-- 6. View indexes of students table
SHOW INDEX FROM students;


-- 7. View indexes of enrollment table
SHOW INDEX FROM enrollment;


-- 8. Check query execution plan
EXPLAIN
SELECT *
FROM students
WHERE city = 'Bangalore';


-- 9. Check query execution plan with JOIN
EXPLAIN
SELECT s.name, c.course_name
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;


-- 10. Check query execution plan for marks
EXPLAIN
SELECT *
FROM results
WHERE marks > 80;
