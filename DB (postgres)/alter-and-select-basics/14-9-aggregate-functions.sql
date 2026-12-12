-- 14-9: Aggregate Functions

SELECT COUNT(*) AS total_students
FROM students;

SELECT
  COUNT(*) AS total_students,
  AVG(age) AS average_age,
  MIN(age) AS youngest_age,
  MAX(age) AS oldest_age,
  SUM(age) AS combined_age
FROM students;
