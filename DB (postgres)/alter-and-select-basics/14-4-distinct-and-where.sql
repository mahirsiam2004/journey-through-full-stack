-- 14-4: DISTINCT and WHERE Filtering

-- Remove duplicate values.
SELECT DISTINCT age
FROM students;

-- Filter rows.
SELECT name, age
FROM students
WHERE age >= 21;

-- Exact text match.
SELECT *
FROM students
WHERE name = 'Mahir Siam';
