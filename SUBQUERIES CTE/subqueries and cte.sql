
USE student_project;

-- Q25: Students who scored above the overall average marks
SELECT s.name, r.marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
WHERE r.marks > (
    SELECT AVG(marks)
    FROM results
);


-- Q26: Students who scored above the average marks
-- in their respective courses
SELECT s.name, c.course_name, r.marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
INNER JOIN exams ex
    ON r.exam_id = ex.exam_id
INNER JOIN courses c
    ON ex.course_id = c.course_id
WHERE r.marks > (
    SELECT AVG(r2.marks)
    FROM results r2
    INNER JOIN exams ex2
        ON r2.exam_id = ex2.exam_id
    WHERE ex2.course_id = c.course_id
);


-- Q27: Find the second-highest scoring student
SELECT s.name, r.marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
ORDER BY r.marks DESC
LIMIT 1 OFFSET 1;


-- Q28: Courses having more enrollments
-- than the average course enrollment
SELECT c.course_name,
       COUNT(e.student_id) AS total_enrollments
FROM courses c
LEFT JOIN enrollment e
    ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) > (
    SELECT AVG(course_count)
    FROM (
        SELECT COUNT(e2.student_id) AS course_count
        FROM courses c2
        LEFT JOIN enrollment e2
            ON c2.course_id = e2.course_id
        GROUP BY c2.course_id
    ) AS course_totals
);


-- Q29: Students enrolled in both Database Systems
-- and Python Programming
SELECT s.name
FROM students s
INNER JOIN enrollment e
    ON s.student_id = e.student_id
INNER JOIN courses c
    ON e.course_id = c.course_id
WHERE c.course_name IN (
    'Database Systems',
    'Python Programming'
)
GROUP BY s.student_id, s.name
HAVING COUNT(DISTINCT c.course_name) = 2;


-- Q30: Students who have not appeared for any examination
SELECT s.name
FROM students s
LEFT JOIN results r
    ON s.student_id = r.student_id
WHERE r.result_id IS NULL;
