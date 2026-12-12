-- 14-1: ALTER Table and Constraints

CREATE TABLE student_table (
  id SERIAL,
  name VARCHAR(50),
  age INT
);

-- Rename a table.
ALTER TABLE student_table RENAME TO student_tbl;

-- Add a column.
ALTER TABLE student_tbl ADD COLUMN email VARCHAR(50);

-- Rename a column.
ALTER TABLE student_tbl RENAME email TO student_email;

-- Change a column data type.
ALTER TABLE student_tbl
ALTER COLUMN student_email TYPE VARCHAR(100);

-- Drop a column.
-- ALTER TABLE student_tbl DROP COLUMN student_email;

-- Rename back if you are re-running this lesson after earlier changes.
-- ALTER TABLE student_tbl RENAME TO student_table;
