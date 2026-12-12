-- 13-7: Column Constraints

CREATE TABLE contacts (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE,
  age INT CHECK (age >= 0),
  status VARCHAR(20) DEFAULT 'active'
);
