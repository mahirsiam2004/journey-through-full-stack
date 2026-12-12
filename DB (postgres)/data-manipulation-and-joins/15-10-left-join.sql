-- 15-10: LEFT JOIN

-- LEFT JOIN keeps every department row and matching employee rows.
SELECT
  departments.name AS department_name,
  employees.name AS employee_name
FROM departments
LEFT JOIN employees
  ON departments.id = employees.department_id;
