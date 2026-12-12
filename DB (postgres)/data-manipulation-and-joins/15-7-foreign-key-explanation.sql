-- 15-7: Foreign Key Explained

-- A foreign key connects a child table to a parent table.
-- It prevents a child row from referring to a nonexistent parent row.

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  department_id INT
);
