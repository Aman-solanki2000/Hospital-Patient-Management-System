USE hospital_db ;



SELECT name FROM patient
WHERE patient_id IN (
    SELECT patient_id FROM billing WHERE amount > 2000
);