-- 14-6: Comparison, BETWEEN and IN

SELECT * FROM students WHERE age > 20;
SELECT * FROM students WHERE age <= 21;
SELECT * FROM students WHERE age <> 21;

-- BETWEEN includes both endpoints.
SELECT * FROM students
WHERE age BETWEEN 20 AND 22;

-- IN matches a value from a list.
SELECT * FROM students
WHERE age IN (20, 22, 24);
