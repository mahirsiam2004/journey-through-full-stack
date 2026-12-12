-- 15-12: All Joins Overview

-- CROSS JOIN: every department paired with every employee.
SELECT departments.name AS department_name,
       employees.name AS employee_name
FROM departments
CROSS JOIN employees;

-- NATURAL JOIN: joins columns with the same name.
-- It is implicit and can produce unexpected results, so explicit ON is usually safer.
-- Example with tables that both contain a department_id column:
-- SELECT *
-- FROM departments
-- NATURAL JOIN employees;
