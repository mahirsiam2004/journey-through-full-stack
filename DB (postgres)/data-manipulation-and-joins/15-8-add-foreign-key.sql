-- 15-8: Adding a Foreign Key Constraint

ALTER TABLE employees
ADD CONSTRAINT fk_employee_department
FOREIGN KEY (department_id)
REFERENCES departments(id);

INSERT INTO departments (name)
VALUES ('Engineering'), ('Marketing');

INSERT INTO employees (name, department_id)
VALUES ('Mahir Siam', 1), ('Ayesha Rahman', 2);

-- This insert fails because department 999 does not exist:
-- INSERT INTO employees (name, department_id)
-- VALUES ('Invalid Employee', 999);
