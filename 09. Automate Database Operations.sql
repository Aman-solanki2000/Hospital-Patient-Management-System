USE hospital_db ; 

DELIMITER $$

CREATE TRIGGER check_amount
BEFORE INSERT ON billing 
FOR EACH ROW 
BEGIN 
       IF NEW.amount<= 0 THEN 
          SIGNAl SQLSTATE '45000'
          SET MESSAGE_TEXT = 'Invalid amount' ;
      END IF ;
END$$
 
DELIMITER ; 







INSERT INTO billing (amount)
VALUES (-500); 

INSERT INTO billing (amount) 
VALUE (1000) ;










desc billing
 

DELETE FROM billing
WHERE bill_id = 6;