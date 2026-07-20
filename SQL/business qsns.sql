USE banking_fraud;

SELECT COUNT(*) AS Total_Transaction FROM banking_fraud;	-- Total_Transaction

SELECT COUNT(*) AS Total_Fraud FROM banking_fraud WHERE isFraud=1;	-- Total_Fraud

SELECT ROUND( SUM(isFraud)*100.0/COUNT(*),2) AS Fraud_Rate FROM banking_fraud; -- Fraud Rate 

-- Insufficient Balance Transactions
SELECT acct_type, type AS Payment_Type, nameOrig AS name_of_sender, nameDest AS name_of_receiver, date_of_transaction, amount FROM banking_fraud 
WHERE Insufficient_Balance=1;

-- Fraud by Transaction Type
SELECT type, COUNT(*) AS Total_Transactions, SUM(isFraud) AS Fraud_Cases FROM banking_fraud
GROUP BY type
ORDER BY Fraud_Cases DESC;

-- Fraud by Branch
SELECT branch, COUNT(*) AS Total, SUM(isFraud) AS Fraud_Count FROM banking_fraud
GROUP BY branch
HAVING Fraud_Count>0
ORDER BY Fraud_Count DESC;

-- Fraud by time_of_day
SELECT time_of_day, COUNT(*) AS Transactions, SUM(isFraud) AS Fraud_Count
FROM banking_fraud
GROUP BY time_of_day
ORDER BY Fraud_Count DESC;

-- Total Fraud Amount
SELECT ROUND(SUM(amount),2) AS total_fraud_amt FROM banking_fraud WHERE isFraud=1;

-- Average Fraud Amount
SELECT ROUND(AVG(amount),2) AS avg_fraud_amt FROM banking_fraud WHERE isFraud=1;

-- Top 10 Frauds
SELECT nameOrig, nameDest, amount FROM banking_fraud
WHERE isFraud=1
ORDER BY amount DESC
LIMIT 10;

-- Large transaction fraud
SELECT COUNT(*) as total_large_transaction, SUM(isFraud) Fraud FROM banking_fraud
WHERE Large_Transaction=1;

-- Top Fraud Branches
WITH FraudBranch AS
(
SELECT branch, SUM(isFraud) AS Fraud_Count FROM banking_fraud
GROUP BY branch
)
SELECT * FROM FraudBranch
WHERE Fraud_Count>0
ORDER BY Fraud_Count DESC;






