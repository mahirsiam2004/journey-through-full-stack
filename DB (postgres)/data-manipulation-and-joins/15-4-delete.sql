-- 15-4: Deleting Data

-- DELETE removes matching rows.
-- Add a WHERE clause so that only intended rows are removed.
DELETE FROM students
WHERE is_active = FALSE;

-- Preview rows first:
-- SELECT * FROM students WHERE is_active = FALSE;

-- TRUNCATE removes every row and resets a SERIAL sequence.
-- TRUNCATE TABLE students RESTART IDENTITY;
