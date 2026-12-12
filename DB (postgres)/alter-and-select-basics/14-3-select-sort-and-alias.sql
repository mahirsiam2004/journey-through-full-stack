-- 14-3: SELECT Basics: Sorting and Aliases

SELECT name, age FROM students;

-- Sort ascending (ASC is the default).
SELECT name, age
FROM students
ORDER BY age ASC;

-- Sort descending.
SELECT name, age
FROM students
ORDER BY age DESC;

-- Sort by more than one column.
SELECT name, age
FROM students
ORDER BY age DESC, name ASC;

-- Column alias.
SELECT name AS student_name, age AS student_age
FROM students;
