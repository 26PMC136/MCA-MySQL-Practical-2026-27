-- Part C – Altering Table Structure

-- Exercise 5: Add a new column

USE college_db;

ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

DESCRIBE student;

-- Exercise 6: Modify a column

ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100);

DESCRIBE student;

-- Exercise 7: Drop a column

ALTER TABLE department
DROP COLUMN building;

DESCRIBE department;

-- 