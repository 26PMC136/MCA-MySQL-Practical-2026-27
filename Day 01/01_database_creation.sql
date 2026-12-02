/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Database Creation
Purpose : Create and select college_db
Author       : LIBIN C
Date         : 02-12-2026

--------------------------------------------------
*/

-- Create database
CREATE DATABASE IF NOT EXISTS college_db;

-- Display available databases
SHOW DATABASES;

-- Select database
USE college_db;

-- Verify selected database
SELECT DATABASE();