-- 14-7: LIKE vs ILIKE

-- LIKE is case-sensitive in PostgreSQL.
SELECT * FROM students
WHERE name LIKE 'M%';

-- ILIKE ignores letter case.
SELECT * FROM students
WHERE name ILIKE 'm%';

-- % matches zero or more characters.
-- _ matches exactly one character.
SELECT * FROM students
WHERE email LIKE '%@example.com';
