-- 14-5: Filtering With AND and OR

-- AND: both conditions must be true.
SELECT *
FROM students
WHERE age >= 20 AND is_active = TRUE;

-- OR: at least one condition must be true.
SELECT *
FROM students
WHERE age < 20 OR age > 22;

-- Parentheses make mixed conditions easier to read.
SELECT *
FROM students
WHERE is_active = TRUE
  AND (age >= 20 OR name LIKE 'M%');
