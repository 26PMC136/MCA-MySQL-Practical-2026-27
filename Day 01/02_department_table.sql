USE college_db;


CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,

    department_name VARCHAR(50) NOT NULL UNIQUE,

    building VARCHAR(50) DEFAULT 'Main Block'
);

DESCRIBE department;

SHOW TABLES;