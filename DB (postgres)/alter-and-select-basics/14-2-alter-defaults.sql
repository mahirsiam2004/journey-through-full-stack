-- 14-2: ALTER Default Values and Column Constraints

ALTER TABLE student_tbl
ALTER COLUMN age SET DEFAULT 18;

ALTER TABLE student_tbl
ALTER COLUMN name SET NOT NULL;

-- Add constraints after creating a table.
ALTER TABLE student_tbl
ADD CONSTRAINT student_age_check CHECK (age >= 0);

-- Remove constraints or defaults.
-- ALTER TABLE student_tbl ALTER COLUMN age DROP DEFAULT;
-- ALTER TABLE student_tbl DROP CONSTRAINT student_age_check;
