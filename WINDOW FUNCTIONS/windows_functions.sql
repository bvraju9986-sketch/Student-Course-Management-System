
USE student_project;

-- Q31: Rank students based on marks
SELECT s.name,
       r.marks,
       RANK() OVER (
           ORDER BY r.marks DESC
       ) AS student_rank
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id;


-- Q32: Find top 3 students in each course
WITH ranked_students AS (
    SELECT s.name,
           c.course_name,
           r.marks,
           DENSE_RANK() OVER (
               PARTITION BY c.course_id
               ORDER BY r.marks DESC
           ) AS student_rank
    FROM students s
    INNER JOIN results r
        ON s.student_id = r.student_id
    INNER JOIN exams ex
        ON r.exam_id = ex.exam_id
    INNER JOIN courses c
        ON ex.course_id = c.course_id
)
SELECT *
FROM ranked_students
WHERE student_rank <= 3;


-- Q33: Assign ROW_NUMBER based on marks
SELECT s.name,
       r.marks,
       ROW_NUMBER() OVER (
           ORDER BY r.marks DESC
       ) AS row_num
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id;


-- Q34: Use DENSE_RANK to identify equal marks
SELECT s.name,
       r.marks,
       DENSE_RANK() OVER (
           ORDER BY r.marks DESC
       ) AS dense_rank
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id;


-- Q35: Compare current and previous examination marks
SELECT s.name,
       ex.exam_name,
       r.marks,
       LAG(r.marks) OVER (
           PARTITION BY s.student_id
           ORDER BY ex.exam_date
       ) AS previous_marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
INNER JOIN exams ex
    ON r.exam_id = ex.exam_id;


-- Q36: Display next examination marks
SELECT s.name,
       ex.exam_name,
       r.marks,
       LEAD(r.marks) OVER (
           PARTITION BY s.student_id
           ORDER BY ex.exam_date
       ) AS next_marks
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
INNER JOIN exams ex
    ON r.exam_id = ex.exam_id;


-- Q37: Divide students into 4 performance groups
SELECT s.name,
       r.marks,
       NTILE(4) OVER (
           ORDER BY r.marks DESC
       ) AS performance_group
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id;


-- Q38: Calculate cumulative average marks
SELECT s.name,
       ex.exam_name,
       r.marks,
       AVG(r.marks) OVER (
           PARTITION BY s.student_id
           ORDER BY ex.exam_date
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS cumulative_average
FROM students s
INNER JOIN results r
    ON s.student_id = r.student_id
INNER JOIN exams ex
    ON r.exam_id = ex.exam_id;
