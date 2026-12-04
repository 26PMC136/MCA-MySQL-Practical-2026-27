-- Part B – Modifying Data (UPDATE & DELETE)

--  Exercise 1 : Update a single student record

USE college_db;

UPDATE student
SET department_id = 2
WHERE student_name = 'Arun Kumar';

SELECT * FROM student
WHERE student_name = 'Arun Kumar';

--  Exercise 2 : Increase all course fees by 10%

UPDATE course
SET course_fee = course_fee * 1.10;

SELECT * FROM course;

--  Exercise  3: Delete Amit Singh
DELETE FROM student
WHERE student_name = 'Amit Singh';

SELECT * FROM student;

-- Exercise 4 : Try deleting the Science department

SELECT * FROM department;

DELETE FROM department
WHERE department_name = 'Science';