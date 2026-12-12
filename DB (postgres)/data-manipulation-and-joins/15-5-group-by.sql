-- 15-5: GROUP BY

-- Group rows and calculate one aggregate value per group.
SELECT age, COUNT(*) AS student_count
FROM students
GROUP BY age
ORDER BY age;

SELECT is_active, COUNT(*) AS student_count
FROM students
GROUP BY is_active;
