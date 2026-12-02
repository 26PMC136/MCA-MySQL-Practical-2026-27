/*
Topic: Constraint Testing
Purpose: To test different constraints in MySQL.
*/

USE college_db;

-- 1. PRIMARY KEY: Uniquely identifies each record.
-- 2. NOT NULL: Prevents empty NULL values.
-- 3. UNIQUE: Prevents duplicate values.
-- 4. CHECK: Ensures values satisfy a given condition.
-- 5. FOREIGN KEY: Maintains relationships between tables.
-- 6. DEFAULT: Assigns a predefined value automatically.
-- 7. AUTO_INCREMENT: Generates IDs automatically.


-- Insert valid department records
-- Adds department details into the department table.

INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');


-- Insert valid student record
-- Adds a student with valid details.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);


-- Test UNIQUE constraint
-- Prevents duplicate email addresses.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'arun@gmail.com', 22, '2026-06-02', 1);


-- Test NOT NULL constraint
-- Student name cannot contain NULL.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'test@gmail.com', 21, '2026-06-03', 1);


-- Test CHECK constraint
-- Student age must be 18 or above.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Kiran', 'kiran@gmail.com', 15, '2026-06-04', 1);


-- Test FOREIGN KEY constraint
-- Department ID must exist in the department table.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Vishnu', 'vishnu@gmail.com', 22, '2026-06-05', 99);


-- Test DEFAULT constraint
-- Automatically assigns Active when status is not provided.

INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anand', 'anand@gmail.com', 23, '2026-06-06', 1);


-- Display all student records
SELECT * FROM student;