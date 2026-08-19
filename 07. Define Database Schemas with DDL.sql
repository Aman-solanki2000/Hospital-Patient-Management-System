USE hospital_db ; 

CREATE TABLE medicine (
medicine_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100),
price DECIMAL (10,2),
stock INT 
);


INSERT INTO medicine( name , price, stock )
VALUES ( 'Paracetamol', 50 , 100),
	   ( 'Crocin' , 40 , 200),
       ('Aspirn' , 30 , 40 ) ; 
       
       
       
SELECT * 
FROM medicine ; 

