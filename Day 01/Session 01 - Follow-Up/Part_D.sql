-- Part D – Querying Data (The Next Level)
-- Exercise 8: Filtering with AND

USE college_db;
SELECT *
FROM student
WHERE age > 20
AND department_id = 1;

-- Exercise 9: Pattern Matching with LIKE

SELECT *
FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: Sorting with ORDER BY

SELECT *
FROM student
ORDER BY admission_date DESC;

-- Exercise 11: Aggregate Functions (COUNT and AVG)
-- A. Find the total number of students.
SELECT COUNT(*) AS total_students
FROM student;

-- B. Find the average age of students.

SELECT AVG(age) AS average_age
FROM student;

-- Exercise 12: Grouping with GROUP BY

SELECT department_id, COUNT(*) AS total_students
FROM student
GROUP BY department_id;

-- Exercise 13: INNER JOIN

SELECT
    student.student_name,
    student.email,
    department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;

SELECT * FROM student;