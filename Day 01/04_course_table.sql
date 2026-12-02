/*
--------------------------------------------------
Course       : MCA MySQL Practical
Session      : Day 01 - MySQL Basics
Exercise     : 04 - Course Table Creation
Purpose      : Store college course information
--------------------------------------------------
*/

-- Step 1: Select database
USE college_db;

-- Step 2: Create Course table
CREATE TABLE IF NOT EXISTS course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,

    course_name VARCHAR(100) NOT NULL,

    course_code VARCHAR(20) UNIQUE NOT NULL,

    duration INT CHECK (duration > 0),

    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),

    status VARCHAR(20) DEFAULT 'Active'
);

-- Step 3: Display table structure
DESCRIBE course;

-- Step 4: Display all tables
SHOW TABLES;

-- Step 5: Display table creation statement
SHOW CREATE TABLE course;