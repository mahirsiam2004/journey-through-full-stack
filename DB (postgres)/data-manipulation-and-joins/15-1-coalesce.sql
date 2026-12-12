-- 15-1: Handling NULL With COALESCE

-- COALESCE returns the first value that is not NULL.
SELECT name,
       COALESCE(student_email, 'No email') AS email
FROM student_tbl;

-- PostgreSQL can use it to calculate numeric defaults too.
SELECT name,
       COALESCE(age, 0) AS age
FROM student_tbl;
