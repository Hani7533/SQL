-- subqueries

CREATE DATABASE payments_db;

-- WINDOW ANALYTIC FUNCTIONS

USE payments_db;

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


-- -- --- --------------------------------------------------------------------------
-- Concept 1: ROW_NUMBER() - The Basic Counter
-- ROW_NUMBER() is the simplest window function. It assigns a unique, sequential integer to each row within its window. If you just want to number your rows, this is the function to use.
-- Why use it?
-- To create a unique ranking for every single row.
-- To find the "Nth" row in a set (e.g., the 5th most recent transaction).
-- To clean up data or prepare it for systems that require a unique sequence.


-- Syntax:
-- ROW_NUMBER() OVER (ORDER BY column_name [ASC|DESC])
-- ROW_NUMBER() Practice Questions
-- Let's use our transactions table to understand this.

-- Question 1: List all transactions and number them from most expensive to least expensive. 
SELECT
    TransactionID,
    CustomerID,
    Amount,
    ProductCategory,
    ROW_NUMBER() OVER (ORDER BY Amount DESC) AS PriceRank
FROM
    transactions;
    
-- Question 2: List all transactions and number them from the most recent to the oldest.

SELECT
    TransactionID,
    TransactionDate,
    Amount,
    ROW_NUMBER() OVER (ORDER BY TransactionDate DESC) AS RecencyRank
FROM
    transactions;

-- Question 3: For customer with CustomerID = 2, number their transactions from oldest to newest.

SELECT
    TransactionID,
    TransactionDate,
    Amount,
    ROW_NUMBER() OVER (ORDER BY TransactionDate ASC) AS PurchaseOrder
FROM
    transactions
WHERE
    CustomerID = 2;
    

-- Concept 2: RANK() and DENSE_RANK() - Handling Ties

/*
The Simple Difference: RANK() vs. DENSE_RANK()
Imagine you're judging a competition where students get a score.
Both RANK() and DENSE_RANK() have one thing in common: They give the same rank to competitors who have the same score (a tie).
The difference is what happens after the tie.

RANK() - The "Olympic Medal" Method
Think of RANK() like an Olympic race.
1st place gets a Gold medal.
Two people tie for 2nd place. They both get Silver medals.
Who gets the Bronze medal? Nobody! Since two people took the 2nd spot, the 3rd spot is now empty.
The next person after the tie is considered 4th place.
RANK() skips the next rank(s) after a tie. It counts the number of people who are tied and skips that many places.
The sequence looks like this: 1, 2, 2, 4, 5... (It skips 3)

DENSE_RANK() - The "Price Tier" Method
Think of DENSE_RANK() like creating price tiers for products.
The most expensive product is Tier 1.
Two products are tied for the second-highest price. They are both in Tier 2.
What is the next tier? It's simply Tier 3. It doesn't matter how many products were in Tier 2. The next distinct price level is Tier 3.
DENSE_RANK() does not skip any ranks. It creates a "dense" or compact sequence of ranks.
The sequence looks like this: 1, 2, 2, 3, 4... (No skips)


When Should You Use Which?
Use RANK() for "Leaderboard" style rankings.
Use it when the number of people ahead of you matters. If you get rank #4, it means three people scored higher than you. This is common in competitive rankings.
Use DENSE_RANK() for "Top-N per Group" analysis.
Use it when you want to find all items in the "top 3 price levels" or "top 5 score tiers."
 You don't want a tie for 2nd place to prevent you from seeing the 3rd place items. This is more common in business analysis.
*/

-- What happens if two transactions have the exact same amount? 
-- ROW_NUMBER() would just assign them different numbers. But what if we want them to have the same rank?


-- RANK(): Assigns the same rank to rows with the same value. However, it leaves a "gap" in the sequence for the next rank. (e.g., 1, 2, 2, 4)
-- DENSE_RANK(): Also assigns the same rank to rows with the same value, but it does not leave a gap. (e.g., 1, 2, 2, 3)



-- Why use them?
-- RANK() is useful for official rankings where you need to see exactly how many people are "ahead" of you.
-- DENSE_RANK() is perfect for "Top N" lists where you don't want to miss entries because of ties. For example, "Show me all products in the top 3 price tiers".

-- This query clearly shows the difference. Notice we have two transactions for $95.00.

SELECT
    Amount,
    ProductDescription,
    ROW_NUMBER() OVER (ORDER BY Amount DESC) AS RowNum,
    RANK() OVER (ORDER BY Amount DESC) AS RankNum,
    DENSE_RANK() OVER (ORDER BY Amount DESC) AS DenseRankNum
FROM
    transactions
ORDER BY
    Amount DESC
LIMIT 15;


-- Question 1: Rank all transactions by Amount (descending), showing the difference between RANK and DENSE_RANK.
SELECT
    Amount,
    ProductDescription,
    RANK() OVER (ORDER BY Amount DESC) AS RankNum,
    DENSE_RANK() OVER (ORDER BY Amount DESC) AS DenseRankNum
FROM
    transactions;
    
-- Explanation: This is our baseline comparison. Scroll through the results to find transactions with the same amount and observe how the ranks differ.

-- Question 2: Find all transactions that are in the top 5 price tiers (levels).

-- DENSE_RANK is perfect for this!
WITH RankedTransactions AS (
    SELECT
        TransactionID,
        CustomerID,
        Amount,
        DENSE_RANK() OVER (ORDER BY Amount DESC) AS PriceRank
    FROM
        transactions
)
SELECT
    *
FROM
    RankedTransactions
WHERE
    PriceRank <= 5;

-- Explanation: If we used RANK() or ROW_NUMBER(), 
-- we might miss some transactions if there were ties in the top 5. DENSE_RANK() ensures we get all transactions belonging to the top 5 unique price points.


-- Question 3: Rank transactions based on the quantity purchased, from highest to lowest.
SELECT
    Quantity,
    ProductDescription,
    Amount,
    RANK() OVER (ORDER BY Quantity DESC) AS QuantityRank
FROM
    transactions;

-- Explanation: This is a good example as Quantity will have many ties, making the behavior of RANK() very clear.

-- Question 4: What is the rank of transactions with a discount of 10% (0.10) when ranked by discount amount?

SELECT
    TransactionID,
    Discount,
    Amount,
    DENSE_RANK() OVER (ORDER BY Discount DESC) AS DiscountRank
FROM
    transactions
WHERE
    Discount = 0.10;
    
    
    
--  Concept 3: PARTITION BY - The Game Changer

-- This is where window functions become incredibly powerful. 
-- The PARTITION BY clause divides the rows into smaller "partitions" or groups.
--  The window function is then applied independently to each partition and resets for the next one.


-- It's like running a GROUP BY inside your window function!
-- Why use it?
-- To perform calculations within specific groups, like finding the most expensive product within each category.
-- To number items sequentially for each customer. (e.g., find a customer's 1st, 2nd, 3rd purchase).
-- To compare a row's value to the average/max/min of its group.

-- Syntax:
-- FUNCTION() OVER (PARTITION BY column_to_group_by ORDER BY column_to_sort_by)


-- Question 1: For each ProductCategory, rank the transactions from most expensive to least expensive.
-- you can see it creates partitions like books, clothing , electronics , grocery and basis that it gives output

SELECT
    TransactionID,
    ProductCategory,
    Amount,
    RANK() OVER (PARTITION BY ProductCategory ORDER BY Amount DESC) AS CategoryPriceRank
FROM
    transactions
ORDER BY
    ProductCategory,
    CategoryPriceRank;
    
-- Explanation: This is the classic example. 
-- The RANK() will restart from 1 for each new ProductCategory. 
-- You can now easily see the #1 most expensive item in 'Electronics', 'Clothing', 'Furniture', etc., all in one query.

-- Question 2: Assign a sequential purchase number to each customer's transactions, ordered by date.

SELECT
    CustomerID,
    TransactionID,
    TransactionDate,
    Amount,
    ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY TransactionDate ASC) AS CustomerPurchaseNumber
FROM
    transactions
ORDER BY
    CustomerID,
    TransactionDate;
    

-- Question 3: Find the top 2 most expensive transactions for each Location.

WITH RankedTransactions AS (
    SELECT
        Location,
        TransactionID,
        ProductDescription,
        Amount,
        ROW_NUMBER() OVER (PARTITION BY Location ORDER BY Amount DESC) AS LocationPriceRank
    FROM
        transactions
)
SELECT
    *
FROM
    RankedTransactions
WHERE
    LocationPriceRank <= 2
ORDER BY
    Location,
    LocationPriceRank;

-- Explanation: This combines PARTITION BY with the CTE pattern we learned earlier. It's a very common and powerful technique for "Top N per group" analysis.

-- Question 4: Rank transactions within each PaymentMethod based on the discount given (highest discount gets rank 1).

SELECT
    PaymentMethod,
    TransactionID,
    Amount,
    Discount,
    DENSE_RANK() OVER (PARTITION BY PaymentMethod ORDER BY Discount DESC) AS DiscountRankByPaymentMethod
FROM
    transactions
ORDER BY
    PaymentMethod,
    DiscountRankByPaymentMethod;
    
-- Explanation: This allows us to see which payment methods are associated with the highest discounts.
--  Notice the rank restarts for 'Cash', 'Credit Card', 'Debit Card', and 'PayPal'.


-- Question 5: Using a JOIN, rank the transactions for each customer MembershipLevel from most to least expensive

SELECT
    cd.FirstName,
    cd.MembershipLevel,
    t.Amount,
    t.ProductDescription,
    RANK() OVER (PARTITION BY cd.MembershipLevel ORDER BY t.Amount DESC) as RankWithinMembership
FROM
    transactions t
JOIN
    customer_details cd ON t.CustomerID = cd.CustomerID
ORDER BY
    cd.MembershipLevel,
    RankWithinMembership;

-- Explanation: This final example shows how you can combine joins with window functions
--  to answer sophisticated business questions, like "Do our 'Gold' members make the highest-value purchases?"
