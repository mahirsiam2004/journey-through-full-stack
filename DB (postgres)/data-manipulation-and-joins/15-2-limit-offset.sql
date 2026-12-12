-- 15-2: LIMIT, OFFSET Pagination

-- LIMIT controls the number of returned rows.
SELECT * FROM students
ORDER BY id
LIMIT 5;

-- OFFSET skips rows; it is commonly used for pagination.
SELECT * FROM students
ORDER BY id
LIMIT 5 OFFSET 5;

-- Formula: OFFSET = (page_number - 1) * page_size
