-- creating a database
CREATE DATABASE dena_bank;

-- use command to make the db operational , so that i can perform operations on it
USE dena_bank;

-- creating table CREATE TABLE <table_name> ()
CREATE TABLE dena_records(
customer_id INT PRIMARY KEY,
customerName VARCHAR(25),
transaction_id INT,
transaction_date DATE,
transaction_amount DECIMAL(10,2),
transaction_type VARCHAR(20)
);

-- insert 10 records in the table
INSERT INTO dena_records (customer_id,customerName,transaction_id,transaction_date,transaction_amount,transaction_type) VALUES
(1, 'John Doe', 1001, '2024-01-01', 150.75, 'Deposit'),
(2, 'Jane Smith', 1002, '2024-01-02', 200.00, 'Withdrawal'),
(3, 'Emily Johnson', 1003, '2024-01-03', 50.50, 'Deposit'),
(4, 'Michael Brown', 1004, '2024-01-04', 400.00, 'Deposit'),
(5, 'Chris Davis', 1005, '2024-01-05', 300.25, 'Withdrawal'),
(6, 'Jessica Miller', 1006, '2024-01-06', 100.00, 'Deposit'),
(7, 'Matthew Wilson', 1007, '2024-01-07', 600.75, 'Withdrawal'),
(8, 'Ashley Moore', 1008, '2024-01-08', 250.00, 'Deposit'),
(9, 'Daniel Taylor', 1009, '2024-01-09', 450.50, 'Deposit'),
(10, 'Laura Anderson', 1010, '2024-01-10', 50.00, 'Withdrawal'),
(11, 'James Thomas', 1011, '2024-01-11', 700.75, 'Deposit'),
(12, 'Patricia Jackson', 1012, '2024-01-12', 150.00, 'Withdrawal'),
(13, 'Robert White', 1013, '2024-01-13', 500.50, 'Deposit'),
(14, 'Linda Harris', 1014, '2024-01-14', 600.00, 'Deposit'),
(15, 'David Martin', 1015, '2024-01-15', 300.00, 'Withdrawal'),
(16, 'Barbara Thompson', 1016, '2024-01-16', 100.50, 'Deposit'),
(17, 'Joseph Garcia', 1017, '2024-01-17', 50.00, 'Withdrawal'),
(18, 'Susan Martinez', 1018, '2024-01-18', 700.00, 'Deposit'),
(19, 'Charles Robinson', 1019, '2024-01-19', 800.75, 'Withdrawal'),
(20, 'Karen Clark', 1020, '2024-01-20', 200.50, 'Deposit');

-- read the records
-- SELECT <columns> FROM TABLE_NAME;
-- * means fetch all the columns / records

SELECT * FROM dena_records;

-- if you dont want to select all the columns
-- but only a few columns
-- SELECT <column_names> FROM TABLE ;

SELECT customer_id, customerName , transaction_amount
FROM dena_records;

-- filtering operations
-- Show all the transactions where the transaction type is deposit
-- WHERE operator

-- WHERE clause allows you to filter the rows based on a condition 
select * from dena_records;

SELECT *
FROM dena_records
WHERE transaction_type = 'Deposit';

--  What is the name of customers and their ids
-- whose amount is less than 100 

SELECT customer_id, customerName , transaction_amount
FROM dena_records
WHERE transaction_amount < 100 ;

-- multiple conditions

SELECT customer_id, customerName , transaction_amount , transaction_type
FROM dena_records
WHERE transaction_amount >  100  AND transaction_type = 'Withdrawal';



-- Creating a table to store customer-specific details
CREATE TABLE customer_details (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(50),
    city VARCHAR(30),
    state VARCHAR(2), -- Storing state as a 2-letter abbreviation
    account_type VARCHAR(20),
    account_open_date DATE,
    email VARCHAR(50)
);

-- Inserting records for our 20 customers
-- This data logically connects to the dena_records table via customer_id
INSERT INTO customer_details (customer_id, full_name, city, state, account_type, account_open_date, email) VALUES
(1, 'John Doe', 'New York', 'NY', 'Checking', '2022-03-15', 'j.doe@email.com'),
(2, 'Jane Smith', 'Los Angeles', 'CA', 'Savings', '2021-11-20', 'j.smith@email.com'),
(3, 'Emily Johnson', 'New York', 'NY', 'Savings', '2023-01-10', 'e.johnson@email.com'),
(4, 'Michael Brown', 'Chicago', 'IL', 'Checking', '2022-08-01', 'm.brown@email.com'),
(5, 'Chris Davis', 'Los Angeles', 'CA', 'Checking', '2023-05-22', 'c.davis@email.com'),
(6, 'Jessica Miller', 'Houston', 'TX', 'Savings', '2021-06-30', 'j.miller@email.com'),
(7, 'Matthew Wilson', 'New York', 'NY', 'Checking', '2023-02-18', 'm.wilson@email.com'),
(8, 'Ashley Moore', 'Phoenix', 'AZ', 'Savings', '2022-12-05', 'a.moore@email.com'),
(9, 'Daniel Taylor', 'Chicago', 'IL', 'Savings', '2023-09-01', 'd.taylor@email.com'),
(10, 'Laura Anderson', 'Houston', 'TX', 'Checking', '2021-02-14', 'l.anderson@email.com'),
(11, 'James Thomas', 'New York', 'NY', 'Savings', '2022-07-19', 'j.thomas@email.com'),
(12, 'Patricia Jackson', 'Los Angeles', 'CA', 'Savings', '2023-10-25', 'p.jackson@email.com'),
(13, 'Robert White', 'Chicago', 'IL', 'Checking', '2021-04-12', 'r.white@email.com'),
(14, 'Linda Harris', 'Phoenix', 'AZ', 'Checking', '2023-08-11', 'l.harris@email.com'),
(15, 'David Martin', 'Houston', 'TX', 'Savings', '2022-01-29', 'd.martin@email.com'),
(16, 'Barbara Thompson', 'New York', 'NY', 'Savings', '2021-09-05', 'b.thompson@email.com'),
(17, 'Joseph Garcia', 'Los Angeles', 'CA', 'Checking', '2023-04-03', 'j.garcia@email.com'),
(18, 'Susan Martinez', 'Chicago', 'IL', 'Savings', '2022-05-16', 's.martinez@email.com'),
(19, 'Charles Robinson', 'Phoenix', 'AZ', 'Checking', '2021-10-30', 'c.robinson@email.com'),
(20, 'Karen Clark', 'Houston', 'TX', 'Savings', '2023-03-20', 'k.clark@email.com');

-- Let's view the new table
SELECT * FROM dena_records;
SELECT * FROM customer_details;

-- COUNT() : len()
-- ALIAS means you are giving the column PET NAME
SELECT COUNT(*)  AS records
FROM dena_records;

-- COUNT() : len()
SELECT COUNT(*) FROM customer_details;

-- where condition 
SELECT *
FROM customer_details
WHERE city = 'New York';

-- can yo tell me in total how many customers are from new york
SELECT COUNT(*)
FROM customer_details
WHERE city = 'New York';

-- Output : there are 5 customers who live in New York .

-- Give me the total number of trasnsactions above 500 

SELECT COUNT(*) AS trans_above_500
FROM dena_records
WHERE transaction_amount > 500; 


-- How many customers are from Chicago and have Checking account type
-- COUNT()

SELECT COUNT(*) AS chic_checking
FROM customer_details
WHERE city = 'Chicago' AND account_type = 'Checking';

-- AGGREGATE FUNCTIONS 

-- COUNT() : counts the number of rows
-- SUM() : calculate the sum of values
-- AVG() : calculayes the average of values
-- MIN () , MAX () ........ 

SELECT * FROM dena_records;

-- How many total transactions are there in dena_records ? 
SELECT COUNT(*)  AS records
FROM dena_records;

-- What is the total amount of money deposited in the bank ?

SELECT SUM(transaction_amount) AS total_transaction
FROM dena_records
WHERE transaction_type = 'Deposit';

-- What was the average withdrawal amount ? 
SELECT AVG(transaction_amount) AS avg_trans_amount
FROM dena_records 
WHERE transaction_type = 'Withdrawal';

-- What was the single largest transaction (either deposit or withdrawal)

SELECT MAX(transaction_amount) as Single_Largest
FROM dena_records;

-- What is the smallest deposit amount we have on record ? 

SELECT MIN(transaction_amount) as MIN_trans_amt
FROM dena_records
WHERE transaction_type = 'Deposit';

-- GROUPING THE DATA : GROUPBY() function
-- mostly used with aggregate fns

-- syntax : select column_to_groupby , aggregate_func(column) from table_name GROUP by column_to_groupby

-- Can you show me the total amount of money for each transaction type 
SELECT * FROM dena_records;

SELECT transaction_type , SUM(transaction_amount) as total_trans_amt
FROM dena_records
GROUP BY transaction_type;

-- WHERE + GROUP BY  : where comes first and then you define groupby
-- Find the avg amount deposited by each customer name
SELECT customerName , AVG(transaction_amount) AS avg_depo_amt
FROM dena_records
WHERE transaction_type = 'Deposit'
GROUP BY customerName;

-- ORDER BY :sorting : by default : ASC 
#  DESC

-- how many transactions has each customer made ?

SELECT customerName , COUNT(transaction_id)
FROM dena_records
GROUP BY customerName
ORDER BY COUNT(transaction_id) DESC;

-- What is the total amount for each transaction type , considering transactions
-- over 100 , show it from largest to smallest

SELECT transaction_type , SUM(transaction_amount) as total_amount
FROM dena_records
WHERE transaction_amount > 100
GROUP BY transaction_type
ORDER BY total_amount DESC;

-- What was the average transaction amount per day in First half of January ? 

SELECT transaction_date , AVG(transaction_amount) as avg_transaction_amount
FROM dena_records
WHERE transaction_date BETWEEN '2024-01-01' AND '2024-01-14'
GROUP BY transaction_date
ORDER BY transaction_date ASC;

-- Which days had the highest total amount deposited?
-- How many transactions did each customer make after January 10th?
-- What was the single largest withdrawal made by each customer?
-- What is the average amount for "small transactions" (under $200) for each transaction type?
-- For transactions on or after Jan 15th, what was the total amount transacted each day?


