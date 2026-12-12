-- 15-6: GROUP BY With HAVING

-- HAVING filters grouped results.
-- WHERE filters rows before grouping.
SELECT age, COUNT(*) AS student_count
FROM students
GROUP BY age
HAVING COUNT(*) > 1
ORDER BY age;
