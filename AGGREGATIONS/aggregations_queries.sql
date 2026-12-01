
USE student_project;

-- Q16: Students enrolled in more than two courses
SELECT s.name,
       COUNT(e.course_id) AS total_courses
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
HAVING COUNT(e.course_id) > 2;


-- Q17: Highest marks scored in each examination
SELECT e.exam_name,
       MAX(r.marks) AS highest_marks
FROM exams e
INNER JOIN results r
    ON e.exam_id = r.exam_id
GROUP BY e.exam_id, e.exam_name;


-- Q18: Average marks for each course
SELECT c.course_name,
       AVG(r.marks) AS average_marks
FROM courses c
INNER JOIN exams e
    ON c.course_id = e.course_id
INNER JOIN results r
    ON e.exam_id = r.exam_id
GROUP BY c.course_id, c.course_name;


-- Q19: Lowest marks scored in each course
SELECT c.course_name,
       MIN(r.marks) AS lowest_marks
FROM courses c
INNER JOIN exams e
    ON c.course_id = e.course_id
INNER JOIN results r
    ON e.exam_id = r.exam_id
GROUP BY c.course_id, c.course_name;


-- Q20: Total marks obtained by each student
SELECT s.name,
       SUM(r.marks) AS total_marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
GROUP BY s.student_id, s.name;


-- Q21: Count students who received grade A
SELECT COUNT(DISTINCT student_id) AS total_students
FROM results
WHERE grade = 'A';


-- Q22: Course-wise enrollment percentages
SELECT
    c.course_name,
    COUNT(e.student_id) AS enrolled_students,
    ROUND(
        COUNT(e.student_id) * 100.0 /
        (SELECT COUNT(*) FROM students),
        2
    ) AS enrollment_percentage
FROM courses c
LEFT JOIN enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;


-- Q23: Course with the highest average marks
SELECT c.course_name,
       AVG(r.marks) AS average_marks
FROM courses c
INNER JOIN exams e
    ON c.course_id = e.course_id
INNER JOIN results r
    ON e.exam_id = r.exam_id
GROUP BY c.course_id, c.course_name
ORDER BY average_marks DESC
LIMIT 1;


-- Q24: Student with the most enrollments
SELECT s.name,
       COUNT(e.course_id) AS total_enrollments
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.name
ORDER BY total_enrollments DESC
LIMIT 1;
