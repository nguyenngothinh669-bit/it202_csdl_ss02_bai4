CREATE table Users (
		UserID int primary key AUTO_INCREMENT ,
        FullName varchar(100),
        Phone int ,
        Email varchar(100) 
); 
ALTER TABLE Users 
ADD Phone_new varchar(15) ; 

UPDATE Users 
SET Phone_new = CAST(Phone AS char) ; 

ALTER table Users 
DROP column Phone, 
CHANGE Phone_new Phone varchar(15) ; 

ALTER table Users 
MODIFY FullName varchar(100) NOT NULL ,
MODIFY Email varchar(100) NOT NULL ,
ADD constraint unique_email unique(email) ,
ADD constraint unique_phone unique(phone);