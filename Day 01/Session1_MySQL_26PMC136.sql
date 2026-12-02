/*
Topic: Library Database Creation
Purpose: Create BOOK and MEMBER tables with constraints.
*/

-- Create database
CREATE DATABASE IF NOT EXISTS library_db;

-- Select database
USE library_db;

-- 1. Create BOOK table
CREATE TABLE IF NOT EXISTS book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(20) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);

-- 2. Create MEMBER table
CREATE TABLE IF NOT EXISTS member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);

-- 3. Display all tables
SHOW TABLES;

-- 4. Display BOOK table structure
DESCRIBE book;

-- 5. Display MEMBER table structure
DESCRIBE member;