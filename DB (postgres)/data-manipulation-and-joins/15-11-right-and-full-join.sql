-- 15-11: RIGHT and FULL JOIN

-- RIGHT JOIN keeps every employee row, including unmatched employees.
SELECT departments.name AS department_name,
       employees.name AS employee_name
FROM departments
RIGHT JOIN employees
  ON departments.id = employees.department_id;

-- FULL JOIN keeps unmatched rows from both tables.
SELECT departments.name AS department_name,
       employees.name AS employee_name
FROM departments
FULL JOIN employees
  ON departments.id = employees.department_id;
