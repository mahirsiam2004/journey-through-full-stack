-- 15-3: Updating Data

-- Always add a WHERE clause unless every row should change.
UPDATE students
SET age = 23
WHERE name = 'Mahir Siam';

UPDATE students
SET is_active = FALSE
WHERE age > 30;

SELECT * FROM students;
