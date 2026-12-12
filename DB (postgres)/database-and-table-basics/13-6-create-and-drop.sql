-- 13-6: Create and Drop Databases and Tables

-- Database commands are normally run outside an existing target database.
CREATE DATABASE demo_db_pct;

CREATE TABLE student_table (
  id SERIAL,
  name VARCHAR(50),
  age INT
);

-- Drop only when the table or database is no longer needed.
-- DROP TABLE student_table;
-- DROP DATABASE demo_db_pct;
