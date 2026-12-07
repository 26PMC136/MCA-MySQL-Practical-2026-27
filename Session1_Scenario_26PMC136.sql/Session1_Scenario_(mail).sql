-- Step 1: Create the database
CREATE DATABASE citycare_db;

-- Select the database
USE citycare_db;

SHOW DATABASES;

-- Department table
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);

-- Doctor table
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(30) NOT NULL UNIQUE,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Patient table
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(3) NOT NULL,

    CHECK (blood_group IN
    ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

-- Appointment table
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_datetime DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',

    FOREIGN KEY (doctor_id)
    REFERENCES doctor(doctor_id),

    FOREIGN KEY (patient_id)
    REFERENCES patient(patient_id),

    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

-- Verify table structure

SHOW TABLES;

DESCRIBE department;

DESCRIBE doctor;

DESCRIBE patient;

DESCRIBE appointment;

-- 1. Insert departments
INSERT INTO department (department_name, floor_number)
VALUES
('Cardiology', 2),
('Pediatrics', 3),
('Orthopedics', 1),
('General Medicine', 4);
-- 2. Insert doctors
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED101', 'Arun Kumar', 'Cardiologist', 'arun@gmail.com', 1),
('MED102', 'Priya Sharma', 'Pediatrician', 'priya@gmail.com', 2),
('MED103', 'Rahul Das', 'Orthopedic Surgeon', 'rahul@gmail.com', 3);

-- 3. Insert patients
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Vijay Kumar', '2000-05-15', '9876543210', 'A+'),
('Anjali Menon', '1998-08-20', '9876543211', 'B+'),
('Kiran Raj', '2002-01-10', '9876543212', 'O+');

-- 4. Insert appointments
INSERT INTO appointment
(appointment_datetime, doctor_id, patient_id, status)
VALUES
('2026-12-08 10:00:00', 1, 1, 'Scheduled'),
('2026-12-08 11:00:00', 2, 2, 'Completed'),
('2026-12-09 09:30:00', 3, 3, 'Scheduled');

-- Step 5: Display the inserted records
SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;

-- Test constraints (Important) --
-- Test 1: Insert a doctor with a non-existing department ID
INSERT INTO doctor
(registration_number, doctor_name, specialization, email, department_id)
VALUES
('MED999', 'John Mathew', 'Cardiologist', 'john@gmail.com', 99);

-- Test 2: Insert an invalid blood group
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Test Patient', '2001-01-01', '9876543299', 'C+');

-- Test 3: Insert duplicate phone numbers
INSERT INTO patient
(patient_name, date_of_birth, phone_number, blood_group)
VALUES
('Duplicate Patient', '2000-02-02', '9876543210', 'A+');

-- Test 4: Insert a doctor without a name
INSERT INTO doctor
(registration_number, specialization, email, department_id)
VALUES
('MED888', 'Cardiologist', 'test@gmail.com', 1);