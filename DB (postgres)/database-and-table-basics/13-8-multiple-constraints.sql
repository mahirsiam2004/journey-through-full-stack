-- 13-8: Multiple Constraints and Inserting Data

CREATE TABLE students (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  age INT CHECK (age >= 6),
  is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO students (name, email, age)
VALUES
  ('Mahir Siam', 'mahir@example.com', 22),
  ('Ayesha Rahman', 'ayesha@example.com', 20);

SELECT * FROM students;
