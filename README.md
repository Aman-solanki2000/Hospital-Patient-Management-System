# 🏥 Hospital Database Management System (HDMS)

An advanced Relational Database Management System designed using SQL to efficiently manage, organize, and query relational hospital data models. This system automates daily healthcare operations such as patient records management, doctor scheduling, appointment allocations, and secure transactional billing workflows while ensuring strict data integrity.

---

## 📌 Project Overview & Objectives
Manual data entry in healthcare systems often leads to operational redundancies, appointment conflicts, and billing discrepancies. This project replaces manual administration with a structured SQL schema capable of high-throughput data tracking.

### 🎯 Key Objectives:
* **Efficient Administration:** Seamlessly manage unified Patient, Doctor, Appointment, Treatment, and Billing records.
* **Data Integrity Enforcement:** Eliminate human errors using table constraints, advanced server-side validation blocks, and active relational constraints.
* **Advanced Query Operations:** Implement complex operational logic using Multi-table Joins, subqueries, and grouping metrics.
* **Modern Scalability:** Leverage modern relational database capabilities, including automated execution via **Triggers** and semi-structured **JSON columns** for flexible patient healthcare charts.

---

## 🛠️ Tools & Technologies Used
* **Database Engine:** MySQL / SQL Relational Architecture
* **Modeling Paradigms:** Entity-Relationship Diagramming (ERD) & Relational Schema Mapping
* **SQL Components utilized:** Data Definition Language (DDL), Data Manipulation Language (DML), Aggregate Operations, Triggers, Data Control Blocks.

---

## 📐 Relational Architecture & Schema Mapping

### 📊 Entity-Relationship Diagram (ERD) Core Entities:
1. **Patient:** Tracks basic demographic contexts (`patient_id` [PK], `name`, `age`, `gender`, `phone`, `details` [JSON]).
2. **Doctor:** Manages healthcare resources (`doctor_id` [PK], `name`, `specialization`).
3. **Appointment:** Relational join model linking Patients and Doctors (`appointment_id` [PK], `patient_id` [FK], `doctor_id` [FK], `date`, `status`).
4. **Billing:** Operational transaction log mapping incoming collections (`bill_id` [PK], `patient_id` [FK], `amount`, `status`).
5. **Treatment:** Medical records ledger documenting active patient clinical states (`treatment_id` [PK], `diagnosis`, `details`).

---

## 💻 SQL Implementations & Query Paradigms

### 🔍 1. Relational Joins & Data Extraction
Combines localized table schemas dynamically to pull unified tracking reports (e.g., matching a patient to their specific attending specialist and timestamp):
```sql
SELECT p.name AS patient, d.name AS doctor, a.date 
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id;
```

### 📊 2. Aggregations & Workload Analysis
Calculates workload and data summaries across specific constraints using aggregate operations like `COUNT()` and `SUM()` alongside `GROUP BY`:
```sql
-- Track operational resource workloads per doctor
SELECT doctor_id, COUNT(*) AS Total_appointment 
FROM appointment 
GROUP BY doctor_id;

-- Track absolute revenue metrics from billing ledger
SELECT SUM(amount) AS Total_revenue FROM billing;
```

### 🧠 3. Advanced Nested Subqueries
Isolates deep target patterns by executing sub-selections across nested relationship fields:
```sql
-- Retrieve names of high-paying premium patients
SELECT name FROM patient 
WHERE patient_id IN (SELECT patient_id FROM billing WHERE amount > 2000);
```

### 🔒 4. Data Integrity, Constraints, & Automated Triggers
Enforces strict programmatic business rules using data range definitions and conditional verification blocks:
```sql
-- Restrict data mutations from recording corrupted or invalid values
ALTER TABLE patient ADD CONSTRAINT chk_age CHECK (age > 0);
ALTER TABLE billing ADD CONSTRAINT chk_amount CHECK (amount > 0);

-- Automated BEFORE INSERT Database Trigger to validate financial transactions
DELIMITER $$
CREATE TRIGGER check_amount
BEFORE INSERT ON billing
FOR EACH ROW BEGIN
    IF NEW.amount <= 0 THEN 
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid amount';
    END IF;
END$$
DELIMITER ;
```

### 📄 5. Semi-Structured JSON Integration
Integrates modern data schemas inside formal tables to store variable parameters (like multi-tier patient allergies or dynamic blood groups) without schema reconstruction:
```sql
ALTER TABLE patient ADD details JSON;
INSERT INTO patient (name, details) 
VALUES ('Aman Sharma', '{"blood_group":"O+", "allergy":"None"}');
```

---

## ⚠️ Challenges Faced & Overcoming Them
* **Complex Schema Relations:** Resolved structural cross-referencing and key validation loop exceptions by structuring strict `1:N` and `1:1` relational logic inside the operational ER diagram.
* **Trigger Exceptions:** Mitigated nested transactional errors during dynamic runtime updates by engineering clean conditional exceptions utilizing SQLSTATE handling standards.

---

## 🚀 Future Scope & Enhancements
* **Multi-Tenant Access Control:** Build dedicated role-based secure login infrastructures separating permissions for Admins, Doctors, and Patients.
* **Interface Middleware Development:** Wrap the core database backend with an interactive web portal or high-fidelity UI application layer.
* **Analytical BI Integration:** Create predictive health pipelines utilizing real-time analytics to auto-generate hospital operational metrics.

---
*Developed by **Aman Solanki** — Database Management System Project Portfolio.*
