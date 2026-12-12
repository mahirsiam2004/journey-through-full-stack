-- 13-9: Methods to Insert Data

-- Method 1: Insert one complete row.
INSERT INTO students (name, email, age)
VALUES ('Nadia Khan', 'nadia@example.com', 21);

-- Method 2: Insert multiple rows in one statement.
INSERT INTO students (name, email, age)
VALUES
  ('Arman Ali', 'arman@example.com', 23),
  ('Sumaiya Islam', 'sumaiya@example.com', 19);

-- Method 3: Copy matching rows from another table.
-- SELECT * INTO student_backup
-- FROM students
-- WHERE age >= 20;
