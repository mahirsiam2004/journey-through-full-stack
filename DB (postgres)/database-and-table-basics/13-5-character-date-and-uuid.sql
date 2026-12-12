-- 13-5: Character, Date and UUID Data Types

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  username VARCHAR(50) NOT NULL,
  email TEXT,
  bio CHAR(20),
  birth_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, birth_date)
VALUES ('mahir', 'mahir@example.com', '2004-01-15');

SELECT * FROM users;
