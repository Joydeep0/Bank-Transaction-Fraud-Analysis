CREATE DATABASE banking_fraud;
USE banking_fraud;
CREATE TABLE banking_fraud(
	type VARCHAR(20),
    branch VARCHAR(100),
    amount DECIMAL(15,2),
    nameOrig VARCHAR(30),
    oldbalanceOrg DECIMAL(15,2),
    newbalanceOrig DECIMAL(15,2),
    nameDest VARCHAR(30),
    oldbalanceDest DECIMAL(15,2),
    newbalanceDest DECIMAL(15,2),
    unusuallogin INT,
    isFlaggedFraud INT,
    acct_type VARCHAR(30),
    date_of_transaction VARCHAR(30),
    time_of_day VARCHAR(20),
    isFraud INT,
    Insufficient_Balance INT,
    Large_Transaction INT
    );
SELECT COUNT(*) FROM banking_fraud;
SELECT * FROM banking_fraud;

drop TABLE banking_fraud;
LOAD DATA LOCAL INFILE 'E:/PROJECTS/New folder/Notebooks/cleaned_dataset.csv'
INTO TABLE banking_fraud
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

UPDATE banking_fraud
SET date_of_transaction = STR_TO_DATE(date_of_transaction, '%Y-%m-%d');
