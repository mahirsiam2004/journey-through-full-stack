-- 13-10: Inserting Data Without Column Names

-- Column names can be omitted only when values follow the exact table column order.
-- This is less readable and is usually avoided.
-- students has: id, name, email, age, is_active

INSERT INTO students
VALUES (DEFAULT, 'Tanvir Hasan', 'tanvir@example.com', 24, DEFAULT);

SELECT * FROM students;
