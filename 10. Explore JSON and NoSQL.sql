USE hospital_db ; 

ALTER TABLE patient ADD details JSON;

INSERT INTO patient (name, details)
VALUES ('Aman sharma', '{"blood_group":"O+","allergy":"None"}');

SELECT name, details->'$.blood_group' FROM patient;  

SELECT details 
FROM patient ;