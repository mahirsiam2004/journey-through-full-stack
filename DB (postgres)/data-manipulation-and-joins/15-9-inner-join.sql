-- 15-9: Understanding INNER JOIN

-- INNER JOIN returns only matching rows from both tables.
SELECT
  employees.id,
  employees.name AS employee_name,
  departments.name AS department_name
FROM employees
INNER JOIN departments
  ON employees.department_id = departments.id;
