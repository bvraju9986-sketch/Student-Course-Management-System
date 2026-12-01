
USE student_project;

-- Q9: Students enrolled in Database Systems
SELECT s.name
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
WHERE c.course_name = 'Database Systems';


-- Q10: Student names with their enrolled courses
SELECT s.name, c.course_name
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id;


-- Q11: Count students enrolled in each course
SELECT c.course_name,
       COUNT(e.student_id) AS total_students
FROM courses c
INNER JOIN enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_name;


-- Q12: Examination marks with student and course names
SELECT s.name, c.course_name, r.marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
INNER JOIN exams ex
    ON r.exam_id = ex.exam_id
INNER JOIN courses c
    ON ex.course_id = c.course_id;


-- Q13: Students who have not enrolled in any course
SELECT s.name
FROM students s
LEFT JOIN enrollment e
    ON s.student_id = e.student_id
WHERE e.student_id IS NULL;


-- Q14: Courses with no students enrolled
SELECT c.course_name
FROM courses c
LEFT JOIN enrollment e
    ON c.course_id = e.course_id
WHERE e.course_id IS NULL;


-- Q15: Courses with no examinations conducted
SELECT c.course_name
FROM courses c
LEFT JOIN exams e
    ON c.course_id = e.course_id
WHERE e.exam_id IS NULL;
