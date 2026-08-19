USE hospital_db ;  

INSERT INTO patient( name , age , gender , phone)
VALUES ('Ravi Kumar' , 33 , 'Male' , '9876500000') ;

UPDATE patient 
SET phone = '9999999999'
WHERE patient_id = 1 ; 

DELETE FROM appointment WHERE patient_id=10;
DElETE FROM billing WHERE patient_id = 10 ; 
DELETE FROM patient WHERE patient_id = 10 ;




