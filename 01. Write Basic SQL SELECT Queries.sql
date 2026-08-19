USE hospital_db; 

SELECT *
FROM patient ; 

SELECT name , age 
 FROM patient 
 WHERE gender = 'Female'; 
 
 SELECT *
 FROM doctor 
 WHERE specialization = 'cardiologist' ; 