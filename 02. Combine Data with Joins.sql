USE hospital_db ; 



SELECT p.name AS patient , d.name AS doctor, a.date 
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id 
JOIN doctor d ON a.doctor_id = d.doctor_id ;







