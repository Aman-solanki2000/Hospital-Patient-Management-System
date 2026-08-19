CREATE DATABASE hospital_db;
USE hospital_db; 

CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);

CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    specialization VARCHAR(100)
);

CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    date DATE,
    status VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

CREATE TABLE treatment (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    diagnosis VARCHAR(100),
    details VARCHAR(100),
    FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id)
);

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    amount DECIMAL(10,2),
    status VARCHAR(50),
    date DATE,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
); 



INSERT INTO patient (name, age, gender, phone) VALUES
('Aman Sharma', 22, 'Male', '9876543210'),
('Priya Verma', 25, 'Female', '9123456780'),
('Rahul Singh', 40, 'Male', '9988776655'),
('Neha Patil', 30, 'Female', '9090909090'),
('Rohit Kumar', 35, 'Male', '8888888888'),
('Sneha Joshi', 28, 'Female', '7777777777'),
('Vikas Gupta', 45, 'Male', '6666666666'),
('Anjali Deshmukh', 32, 'Female', '5555555555'),
('Karan Mehta', 27, 'Male', '4444444444'),
('Pooja Nair', 29, 'Female', '3333333333'); 

INSERT INTO doctor (name, specialization) VALUES
('Dr. Mehta', 'Cardiologist'),
('Dr. Rao', 'Dermatologist'),
('Dr. Khan', 'Orthopedic'),
('Dr. Sharma', 'Neurologist'),
('Dr. Patel', 'General Physician'); 

INSERT INTO appointment (patient_id, doctor_id, date, status) VALUES
(1,1,'2026-04-01','Completed'),
(2,2,'2026-04-02','Pending'),
(3,3,'2026-04-03','Completed'),
(4,4,'2026-04-04','Completed'),
(5,5,'2026-04-05','Pending'),
(6,1,'2026-04-06','Completed'),
(7,2,'2026-04-07','Pending'),
(8,3,'2026-04-08','Completed'),
(9,4,'2026-04-09','Completed'),
(10,5,'2026-04-10','Pending'); 

INSERT INTO treatment (appointment_id, diagnosis, details) VALUES
(1,'Heart Issue','Medication'),
(2,'Skin Allergy','Cream'),
(3,'Fracture','Surgery'),
(4,'Migraine','Tablets'),
(5,'Fever','Paracetamol'); 


INSERT INTO billing (patient_id, amount, status, date) VALUES
(1,5000,'Paid','2026-04-01'),
(2,1500,'Unpaid','2026-04-02'),
(3,8000,'Paid','2026-04-03'),
(4,2000,'Paid','2026-04-04'),
(5,1000,'Unpaid','2026-04-05');