-- Part A – Populating the Database

USE college_db;

INSERT INTO department (department_name, building) 
VALUES 
('Science', 'Block C'),
('Arts', 'Block D');


INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 41),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 42),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 41),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 41);



INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');