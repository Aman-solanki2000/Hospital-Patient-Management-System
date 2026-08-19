USE hospital_db ; 


SELECT COUNT(patient_id) AS Total_patient
 FROM patient ;

SELECT SUM(amount) AS Total_revenue 
FROM billing ; 

SELECT  doctor_id , COUNT(*) AS Total_appointment  
FROM appointment
GROUP BY doctor_id ;


