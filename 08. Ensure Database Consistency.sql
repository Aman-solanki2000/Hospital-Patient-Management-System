USE hospital_db ;

ALTER TABLE patient 
ADD CONSTRAINT chk_age CHECK (age>0) ; 

ALTER TABLE billing 
ADD CONSTRAINT chk_amount CHECK(amount>0) ;









select * from patient ;

INSERT INTO patient (name, age)
VALUES ('Test', -5);

INSERT INTO patient (name, age)
VALUES ('Ravi', 25);

INSERT INTO billing (amount)
VALUE (-5) ; 

INSERT INTO billing (amount)
VALUE (1000) ; 

SELECT * FROM billing

DELETE FROM billing
WHERE bill_id = 9;


DELETE FROM appointment WHERE patient_id=18;
DElETE FROM billing WHERE patient_id = 18 ; 
DELETE FROM patient WHERE patient_id = 18 ;
