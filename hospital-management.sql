-- Create Database
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- Create Patient Table
CREATE TABLE Patients (
    PatientID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Age INT,
    Gender ENUM('Male','Female','Other'),
    Phone VARCHAR(15),
    Address VARCHAR(255)
);

-- Create Doctor Table
CREATE TABLE Doctors (
    DoctorID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Specialization VARCHAR(100),
    Phone VARCHAR(15)
);

-- Create Appointments Table
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY AUTO_INCREMENT,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Diagnosis VARCHAR(255),
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
    FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID) ON DELETE CASCADE
);

-- Insert Sample Patients
INSERT INTO Patients (Name, Age, Gender, Phone, Address)
VALUES
('John Doe', 35, 'Male', '9876543210', 'New York'),
('Emma Watson', 29, 'Female', '9876543211', 'Los Angeles'),
('David Miller', 40, 'Male', '9876543212', 'Chicago');

-- Insert Sample Doctors
INSERT INTO Doctors (Name, Specialization, Phone)
VALUES
('Dr. Smith', 'Cardiologist', '9123456780'),
('Dr. Brown', 'Dermatologist', '9123456781'),
('Dr. White', 'Neurologist', '9123456782');

-- Insert Sample Appointments
INSERT INTO Appointments (PatientID, DoctorID, AppointmentDate, Diagnosis)
VALUES
(1, 1, '2025-08-16', 'High Blood Pressure'),
(2, 2, '2025-08-17', 'Skin Allergy'),
(3, 3, '2025-08-18', 'Migraine');

-- View All Patients
SELECT * FROM Patients;

-- View All Doctors
SELECT * FROM Doctors;

-- View All Appointments
SELECT a.AppointmentID, p.Name AS Patient, d.Name AS Doctor, a.AppointmentDate, a.Diagnosis
FROM Appointments a
JOIN Patients p ON a.PatientID = p.PatientID
JOIN Doctors d ON a.DoctorID = d.DoctorID;
