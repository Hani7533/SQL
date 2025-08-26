-- JOINS in sql

-- creating a database
CREATE DATABASE joins_db;

-- use command to make the db operational , so that i can perform operations on it
USE joins_db;

CREATE TABLE transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    TransactionDate DATE,
    Amount DECIMAL(10, 2),
    PaymentMethod VARCHAR(20),
    Location VARCHAR(50),
    ProductCategory VARCHAR(30),
    ProductDescription VARCHAR(100),
    Quantity INT,
    Discount DECIMAL(5, 2)
);

-- Inserting records
INSERT INTO transactions (CustomerID, TransactionDate, Amount, PaymentMethod, Location, ProductCategory, ProductDescription, Quantity, Discount) VALUES
(1, '2023-03-10', 25.50, 'Credit Card', 'New York', 'Electronics', 'Headphones', 1, 0.05),
(2, '2023-03-11', 120.00, 'PayPal', 'Los Angeles', 'Clothing', 'Shirt', 2, 0.10),
(3, '2023-03-12', 500.75, 'Debit Card', 'Chicago', 'Furniture', 'Chair', 1, 0.00),
(4, '2023-03-13', 80.20, 'Cash', 'Houston', 'Books', 'Novel', 2, 0.15),
(1, '2023-03-14', 30.00, 'Credit Card', 'New York', 'Grocery', 'Milk', 2, 0.00),
(2, '2023-03-15', 95.80, 'PayPal', 'Los Angeles', 'Electronics', 'Laptop', 1, 0.20),
(5, '2023-03-16', 45.99, 'Debit Card', 'Phoenix', 'Clothing', 'Shoes', 1, 0.05),
(3, '2023-03-17', 210.00, 'Cash', 'Chicago', 'Furniture', 'Table', 1, 0.10),
(6, '2023-03-18', 15.25, 'Credit Card', 'San Antonio', 'Books', 'Magazine', 3, 0.00),
(1, '2023-03-19', 60.50, 'PayPal', 'New York', 'Grocery', 'Bread', 2, 0.05),
(7, '2023-03-20', 130.99, 'Debit Card', 'San Diego', 'Electronics', 'Smartphone', 1, 0.15),
(4, '2023-03-21', 75.00, 'Cash', 'Houston', 'Clothing', 'Pants', 1, 0.00),
(2, '2023-03-22', 250.00, 'Credit Card', 'Los Angeles', 'Furniture', 'Sofa', 1, 0.20),
(5, '2023-03-23', 35.75, 'PayPal', 'Phoenix', 'Books', 'Textbook', 1, 0.10),
(8, '2023-03-24', 90.00, 'Debit Card', 'Dallas', 'Electronics', 'Camera', 1, 0.05),
(3, '2023-03-25', 180.50, 'Cash', 'Chicago', 'Grocery', 'Fruits', 5, 0.00),
(6, '2023-03-26', 42.99, 'Credit Card', 'San Antonio', 'Clothing', 'Socks', 3, 0.15),
(1, '2023-03-27', 110.00, 'PayPal', 'New York', 'Furniture', 'Lamp', 1, 0.20),
(9, '2023-03-28', 65.20, 'Debit Card', 'Philadelphia', 'Books', 'Comics', 2, 0.05),
(7, '2023-03-29', 145.80, 'Cash', 'San Diego', 'Electronics', 'Tablet', 1, 0.10),
(2, '2023-03-30', 85.00, 'Credit Card', 'Los Angeles', 'Clothing', 'Jacket', 1, 0.00),
(5, '2023-03-31', 230.75, 'PayPal', 'Phoenix', 'Furniture', 'Desk', 1, 0.15),
(10, '2023-04-01', 40.99, 'Debit Card', 'San Jose', 'Books', 'Dictionary', 1, 0.20),
(4, '2023-04-02', 100.00, 'Cash', 'Houston', 'Electronics', 'Smartwatch', 1, 0.05),
(8, '2023-04-03', 160.20, 'Credit Card', 'Dallas', 'Grocery', 'Vegetables', 4, 0.00),
(3, '2023-04-04', 52.50, 'PayPal', 'Chicago', 'Clothing', 'Hat', 1, 0.10),
(6, '2023-04-05', 125.99, 'Debit Card', 'San Antonio', 'Furniture', 'Shelf', 1, 0.20),
(1, '2023-04-06', 70.00, 'Cash', 'New York', 'Books', 'Thriller', 1, 0.05),
(9, '2023-04-07', 190.80, 'Credit Card', 'Philadelphia', 'Electronics', 'Bluetooth Speaker', 1, 0.15),
(7, '2023-04-08', 95.00, 'PayPal', 'San Diego', 'Clothing', 'T-Shirt', 2, 0.00),
(2, '2023-04-09', 240.50, 'Debit Card', 'Los Angeles', 'Furniture', 'Bed', 1, 0.10),
(5, '2023-04-10', 55.75, 'Cash', 'Phoenix', 'Books', 'Biography', 1, 0.20),
(1, '2023-04-11', 115.00, 'Credit Card', 'New York', 'Electronics', 'Keyboard', 1, 0.05),
(10, '2023-04-12', 170.20, 'PayPal', 'San Jose', 'Grocery', 'Snacks', 3, 0.00),
(4, '2023-04-13', 62.99, 'Debit Card', 'Houston', 'Clothing', 'Gloves', 1, 0.15),
(8, '2023-04-14', 135.80, 'Cash', 'Dallas', 'Furniture', 'Mirror', 1, 0.20),
(3, '2023-04-15', 80.00, 'Credit Card', 'Chicago', 'Books', 'Science Fiction', 1, 0.05),
(6, '2023-04-16', 200.75, 'PayPal', 'San Antonio', 'Electronics', 'Mouse', 1, 0.10),
(9, '2023-04-17', 45.99, 'Debit Card', 'Philadelphia', 'Clothing', 'Belt', 1, 0.00),
(7, '2023-04-18', 105.00, 'Cash', 'San Diego', 'Furniture', 'Rug', 1, 0.15),
(2, '2023-04-19', 150.20, 'Credit Card', 'Los Angeles', 'Books', 'History', 2, 0.20),
(5, '2023-04-20', 75.75, 'PayPal', 'Phoenix', 'Electronics', 'Charger', 1, 0.05),
(1, '2023-04-21', 125.00, 'Debit Card', 'New York', 'Grocery', 'Meat', 2, 0.00),
(4, '2023-04-22', 180.99, 'Cash', 'Houston', 'Clothing', 'Dress', 1, 0.10),
(8, '2023-04-23', 50.50, 'Credit Card', 'Dallas', 'Furniture', 'Ottoman', 1, 0.20);

SELECT * FROM transactions;
SELECT * FROM customer_details;

CREATE TABLE customer_details (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    City VARCHAR(50),
    State VARCHAR(50),
    RegistrationDate DATE,
    MembershipLevel VARCHAR(20),
    LastPurchaseDate DATE
);

-- Inserting 50 sample customer records 
INSERT INTO customer_details (FirstName, LastName, Email, PhoneNumber, City, State, RegistrationDate, MembershipLevel, LastPurchaseDate) VALUES
('Liam', 'Smith', 'liam.smith@example.com', '555-123-4567', 'New York', 'NY', '2022-01-10', 'Gold', '2023-04-25'),
('Olivia', 'Jones', 'olivia.jones@example.com', '555-987-6543', 'Los Angeles', 'CA', '2022-02-15', 'Silver', '2023-04-20'),
('Noah', 'Brown', 'noah.brown@example.com', '555-246-8013', 'Chicago', 'IL', '2022-03-20', 'Bronze', '2023-04-18'),
('Emma', 'Davis', 'emma.davis@example.com', '555-369-1470', 'Houston', 'TX', '2022-04-25', 'Gold', '2023-04-15'),
('Sophia', 'Miller', 'sophia.miller@example.com', '555-789-0123', 'Phoenix', 'AZ', '2022-05-30', 'Silver', '2023-04-12'),
('Ava', 'Wilson', 'ava.wilson@example.com', '555-159-3571', 'San Antonio', 'TX', '2022-06-05', 'Bronze', '2023-04-10'),
('Isabella', 'Moore', 'isabella.moore@example.com', '555-258-4690', 'San Diego', 'CA', '2022-07-10', 'Gold', '2023-04-08'),
('Mia', 'Taylor', 'mia.taylor@example.com', '555-654-3210', 'Dallas', 'TX', '2022-08-15', 'Silver', '2023-04-05'),
('Evelyn', 'Anderson', 'evelyn.anderson@example.com', '555-987-1593', 'Philadelphia', 'PA', '2022-09-20', 'Bronze', '2023-04-02'),
('Abigail', 'Thomas', 'abigail.thomas@example.com', '555-321-6549', 'San Jose', 'CA', '2022-10-25', 'Gold', '2023-03-30'),
('Harper', 'Jackson', 'harper.jackson@example.com', '555-741-8529', 'Jacksonville', 'FL', '2022-11-30', 'Silver', '2023-03-28'),
('Emily', 'White', 'emily.white@example.com', '555-852-9637', 'San Francisco', 'CA', '2022-12-05', 'Bronze', '2023-03-25'),
('Elizabeth', 'Harris', 'elizabeth.harris@example.com', '555-012-3456', 'Austin', 'TX', '2023-01-10', 'Gold', '2023-03-22'),
('Avery', 'Martin', 'avery.martin@example.com', '555-456-7890', 'Columbus', 'OH', '2023-02-15', 'Silver', '2023-03-20'),
('Sofia', 'Thompson', 'sofia.thompson@example.com', '555-890-1234', 'Fort Worth', 'TX', '2023-03-20', 'Bronze', '2023-03-18'),
('Ella', 'Garcia', 'ella.garcia@example.com', '555-135-7924', 'Charlotte', 'NC', '2023-04-25', 'Gold', '2023-03-15'),
('Madison', 'Martinez', 'madison.martinez@example.com', '555-680-2468', 'Indianapolis', 'IN', '2023-05-30', 'Silver', '2023-03-12'),
('Scarlett', 'Robinson', 'scarlett.robinson@example.com', '555-024-6813', 'Seattle', 'WA', '2023-06-05', 'Bronze', '2023-03-10'),
('Victoria', 'Clark', 'victoria.clark@example.com', '555-564-2803', 'Denver', 'CO', '2023-07-10', 'Gold', '2023-03-08'),
('Luna', 'Rodriguez', 'luna.rodriguez@example.com', '555-978-5134', 'El Paso', 'TX', '2023-08-15', 'Silver', '2023-03-05'),
('Grace', 'Lewis', 'grace.lewis@example.com', '555-314-7859', 'Detroit', 'MI', '2023-09-20', 'Bronze', '2023-03-02'),
('Chloe', 'Lee', 'chloe.lee@example.com', '555-753-9641', 'Nashville', 'TN', '2023-10-25', 'Gold', '2023-02-28'),
('Penelope', 'Walker', 'penelope.walker@example.com', '555-864-2097', 'Memphis', 'TN', '2023-11-30', 'Silver', '2023-02-25'),
('Layla', 'Hall', 'layla.hall@example.com', '555-097-3215', 'Oklahoma City', 'OK', '2023-12-05', 'Bronze', '2023-02-22'),
('Riley', 'Allen', 'riley.allen@example.com', '555-468-0259', 'Louisville', 'KY', '2022-01-10', 'Gold', '2023-02-20'),
('Zoey', 'Young', 'zoey.young@example.com', '555-879-3156', 'Las Vegas', 'NV', '2022-02-15', 'Silver', '2023-02-18'),
('Nora', 'Hernandez', 'nora.hernandez@example.com', '555-201-4683', 'Baltimore', 'MD', '2022-03-20', 'Bronze', '2023-02-15'),
('Lily', 'King', 'lily.king@example.com', '555-593-8027', 'Milwaukee', 'WI', '2022-04-25', 'Gold', '2023-02-12'),
('Eleanor', 'Wright', 'eleanor.wright@example.com', '555-904-1638', 'Portland', 'OR', '2022-05-30', 'Silver', '2023-02-10'),
('Hannah', 'Lopez', 'hannah.lopez@example.com', '555-325-7901', 'Albuquerque', 'NM', '2022-06-05', 'Bronze', '2023-02-08'),
('Aurora', 'Hill', 'aurora.hill@example.com', '555-768-0429', 'Tucson', 'AZ', '2022-07-10', 'Gold', '2023-02-05'),
('Aubrey', 'Scott', 'aubrey.scott@example.com', '555-108-3652', 'Fresno', 'CA', '2022-08-15', 'Silver', '2023-02-02'),
('Addison', 'Green', 'addison.green@example.com', '555-491-8370', 'Sacramento', 'CA', '2022-09-20', 'Bronze', '2023-01-30'),
('Stella', 'Adams', 'stella.adams@example.com', '555-823-0569', 'Kansas City', 'MO', '2022-10-25', 'Gold', '2023-01-28'),
('Natalie', 'Baker', 'natalie.baker@example.com', '555-216-4987', 'Long Beach', 'CA', '2022-11-30', 'Silver', '2023-01-25'),
('Cora', 'Gonzalez', 'cora.gonzalez@example.com', '555-549-8701', 'Omaha', 'NE', '2022-12-05', 'Bronze', '2023-01-22'),
('Amelia', 'Nelson', 'amelia.nelson@example.com', '555-932-1045', 'Miami', 'FL', '2023-01-10', 'Gold', '2023-01-20'),
('Willow', 'Carter', 'willow.carter@example.com', '555-357-9102', 'Virginia Beach', 'VA', '2023-02-15', 'Silver', '2023-01-18'),
('Lucy', 'Mitchell', 'lucy.mitchell@example.com', '555-780-2314', 'Colorado Springs', 'CO', '2023-03-20', 'Bronze', '2023-01-15'),
('Paisley', 'Perez', 'paisley.perez@example.com', '555-103-5782', 'Raleigh', 'NC', '2023-04-25', 'Gold', '2023-01-12'),
('Everly', 'Roberts', 'everly.roberts@example.com', '555-486-9013', 'Tulsa', 'OK', '2023-05-30', 'Silver', '2023-01-10');


SELECT * FROM customer_details;
SELECT * FROM transactions;


-- Inner Join

-- Scenario : You need a list of customers along with the details of their transactions

-- Question : Write a SQL query , to retrieve the first name , last name, transaction date 
-- amount, product description for all the transactions

SELECT c.FirstName , c.LastName , t.TransactionDate , t.Amount , t.ProductDescription
FROM customer_details c  -- left table
INNER JOIN transactions t  ON c.CustomerID = t.CustomerID

-- Write a query to find out how much each customer has spent in total,
-- sorted from the highest spending customer to lowest spending customer 
-- top 3

SELECT c.FirstName , c.LastName , SUM(t.Amount) as total_Spent
FROM customer_details c
INNER JOIN transactions t ON c.CustomerID = t.CustomerID
GROUP BY c.CustomerID , c.FirstName , c.LastName 
ORDER BY total_Spent DESC
LIMIT 3;

-- Write a query to find the customers who have made at least 3 purchases and 
-- have spent total of more than $500 

SELECT c.FirstName, c.LastName,c.Email, COUNT(t.TransactionID) AS Total_Purchases ,
SUM(t.Amount) AS Total_Amt
FROM customer_details c
INNER JOIN transactions t ON c.customerID = t.CustomerID
GROUP BY c.CustomerID , c.FirstName , c.LastName
HAVING Total_Purchases >= 3 AND Total_Amt > 500;


-- LEFT JOIN 
-- Scenario : You want to send promotional emails to all the customers , regardless of whetherthey have
-- made any purchases or not

-- Question  : Write a query to retrieve the first name, last name , email of all the customers
-- and if they have made any purchases , include the date of their most recent transaction

SELECT c.FirstName , c.LastName , c.Email , MAX(t.TransactionDate) AS LatestTransactionDate
FROM customer_details c
LEFT JOIN transactions t ON c.CustomerID = t.CustomerID
GROUP BY  c.FirstName , c.LastName , c.Email

-- Scneario :You are analyzing customer engagement based on their registration date

-- Question : For each registration month, find the total number of customers who registered in that month,
-- and how many of those customers have made atleast one purchase.

SELECT DATE_FORMAT(c.RegistrationDate ,'%Y-%m') AS RegistrationMonth,
COUNT(DISTINCT c.CustomerID) AS TotalCustomersRegistered ,
COUNT(DISTINCT t.CustomerID) AS CustomerWithPurchases 
FROM customer_details c 
LEFT JOIN transactions t ON c.CustomerID = t.CustomerID
GROUP BY RegistrationMonth
HAVING CustomerWithPurchases >= 1;

-- Identify the customers with no purchases
-- Query that returns  the firt name, last name and email addresses of the customers,
-- who do not have any corresponding entries in transactions table

SELECT c.FirstName, c.LastName , c.Email
FROM customer_details c
LEFT JOIN transactions t ON c.CustomerID = t.CustomerID
WHERE t.TransactionID IS NULL;



-- RIGHT JOIN
-- Finding Orders and customer details 
 -- Scenario : You need to process all the orders , and if possible associate them with the customer who placed it
 
 -- Question : retrieve th transaction date, amount, payment method, first name , last name of the customers,
 -- for all the trasnactions 
 
SELECT t.TransactionDate , t.Amount , t.PaymentMethod , c.FirstName , c.LastName , c.Email
FROM customer_details c
RIGHT JOIN transactions t ON c.CustomerID = t.CustomerID;
 
-- Scenario : You want to analyze the popularity of different payment methods
-- Question : Determine the total processed amount for each payment method, and count the number of 
-- transactions associated regardless of whether the customer details are available.

SELECT t.PaymentMethod , COUNT(t.TransactionID) AS TotalTransactions
FROM customer_details c 
RIGHT JOIN transactions t  ON c.CustomerID = t.CustomerID
GROUP BY t.PaymentMethod
ORDER BY TotalTransactions DESC;