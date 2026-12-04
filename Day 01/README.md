# Day 01 – MySQL Basics and Constraints

## Overview

This folder contains the SQL practical exercises completed during Day 01 of the MCA MySQL Practical course.

The session focuses on getting started with MySQL, understanding MySQL Workbench, creating databases and tables, using different data types, and implementing database constraints.

## Learning Objectives

- Understand MySQL Server and MySQL Workbench.
- Execute SQL statements using the SQL Editor.
- Create and select databases.
- Create tables using appropriate data types.
- Understand and implement database constraints.
- Insert records into tables.
- Test constraints using valid and invalid data.
- Inspect database and table structures.

## Software Requirements

| **Software**           | **Purpose**                             |
| ---------------------- | --------------------------------------- |
| MySQL Community Server | Database management system              |
| MySQL Workbench        | Graphical interface for executing SQL   |
| Git                    | Version control                         |
| GitHub                 | Online repository for practical records |

## Topics Covered

### 1. Basic MySQL Commands

- `SELECT VERSION();`
- `SHOW DATABASES;`
- `CREATE DATABASE`
- `USE`
- `SELECT DATABASE();`

### 2. Data Types

- INT
- BIGINT
- DECIMAL
- FLOAT
- CHAR
- VARCHAR
- DATE
- DATETIME
- TIME
- TEXT

### 3. Database Constraints

| **Constraint / Attribute** | **Purpose**                              |
| -------------------------- | ---------------------------------------- |
| PRIMARY KEY                | Uniquely identifies each record          |
| AUTO_INCREMENT             | Generates IDs automatically              |
| NOT NULL                   | Prevents NULL values                     |
| UNIQUE                     | Prevents duplicate values                |
| DEFAULT                    | Assigns a default value                  |
| CHECK                      | Validates specified conditions           |
| FOREIGN KEY                | Establishes relationships between tables |

### 4. Tables Created

**College Database (`college_db`)**

- `department` – Stores department information.
- `student` – Stores student details and department references.
- `course` – Stores course information.

**Library Database (`library_db`)**

- `book` – Stores book information.
- `member` – Stores library member information.

## Folder Structure

```text
Day01_MySQL_Basics/
│
├── README.md
├── 01_database_creation.sql
├── 02_department_table.sql
├── 03_student_table.sql
├── 04_course_table.sql
├── 05_constraint_testing.sql
└── 06_Session1_MySQL_26PMC136.sql
```

## SQL Files Description

| **File Name**               | **Description**                                      |
| --------------------------- | ---------------------------------------------------- |
| `01_database_creation.sql`  | Creates and selects the college database             |
| `02_department_table.sql`   | Creates the department table                         |
| `03_student_table.sql`      | Creates the student table with constraints           |
| `04_course_table.sql`       | Creates the course table                             |
| `05_constraint_testing.sql` | Tests different database constraints                 |
| `06_Session1_MySQL_26PMC136.sql`   | Creates the library database, book and member tables |

## Practical Verification

The following commands are used to verify database and table creation:

```sql
SHOW DATABASES;

USE college_db;

SHOW TABLES;

DESCRIBE department;

DESCRIBE student;

DESCRIBE course;

USE library_db;

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;
```

## Learning Outcome

Successfully practised database creation, table creation, data types, constraints, inserting records, and inspecting database structures using MySQL Workbench.

## Practical Status

- [x] MySQL Server connection
- [x] Database creation
- [x] Table creation
- [x] Data types
- [x] Database constraints
- [x] Record insertion
- [x] Constraint testing
- [x] Library database assignment

---

**Course:** Master of Computer Applications (MCA)  
**Academic Year:** 2026–2027  
**Session:** Day 01 – MySQL Basics and Constraints
