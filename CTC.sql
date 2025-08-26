-- Common Table Expressions (CTEs) : The syntax is very straightforward. It always starts with the WITH keyword.


/*
CTEs are temporary, named result sets defined using the WITH keyword.
They make your queries more readable by breaking them into logical, sequential steps.
They are the standard solution for filtering on the results of window functions.
You can chain multiple CTEs together to solve very complex problems in an easy-to-follow way.

*/
-- What is a CTE?
-- A Common Table Expression is a temporary, named result set that 
-- you can reference within a SELECT, INSERT, UPDATE, or DELETE statement.

-- Think of it like giving a nickname to a subquery. You define your "recipe" at the top of your query, 
-- give it a name, and then you can use that name in your main query as if it were a real table.
-- The CTE only exists for the duration of that single query. It's not stored permanently in the database.



/*
Why and Where Do We Use CTEs?

You'll find that CTEs are one of your most-used tools for writing clean SQL.

Readability: They break down complex queries into simple, logical, and readable steps. 
Instead of nesting subqueries inside other subqueries, you define them sequentially at the top.
This makes your code much easier for you and others to understand.

Simplifying Joins and Aggregations: You can prepare or pre-aggregate data in a CTE and then join it to other tables in 
your main query. This is incredibly useful for multi-step calculations.

Using Window Functions: As we discovered, you cannot use a window function like ROW_NUMBER() 
directly in a WHERE clause. The standard and most readable way to solve this is to calculate the window function 
inside a CTE and then filter the results of the CTE in the main query.
Reusability: You can reference the same CTE multiple times within the same main query, which is not possible with a standard subquery.

*/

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

/*
WITH YourCteName AS (
    -- Your query (the "recipe") goes here.
    -- This can be a simple SELECT or a complex query with joins and aggregations.
    SELECT CustomerID, Amount FROM transactions WHERE Location = 'New York'
)
-- Your main query that uses the CTE
SELECT
    *
FROM
    YourCteName;

WITH: The keyword that starts a CTE.
YourCteName: The temporary name you give to your result set.
AS (...): The parentheses contain the query that defines the CTE.
Main Query: The SELECT statement (or UPDATE, DELETE, etc.) that follows the CTE definition. This is where you use your CTE as if it were a table.

*/

-- Example 1: The Simplest CTE (A "Nickname" for a Table)
-- Let's just get a list of all transactions from 'Electronics'. First with a subquery, then with a CTE to see the difference in structure.

-- Old way (Subquery):
SELECT * FROM (SELECT * FROM transactions WHERE ProductCategory = 'Electronics') AS ElectronicsSales;

-- New way (CTE):
WITH ElectronicsSales AS (
    SELECT * FROM transactions WHERE ProductCategory = 'Electronics'
)
SELECT * FROM ElectronicsSales;

-- Explanation: Both queries do the same thing. But the CTE separates the logic. 
-- You first define the "what" (ElectronicsSales), then you use it. This structure becomes invaluable as queries get more complex.


-- Example 2: CTEs for Aggregation
-- Question: Get the full details of customers who have spent more than $300 in total.

/*
Logic: We first need to calculate the total spending for each customer. 
Then, we need to filter that list for totals over $300.
 Finally, we join that filtered list to the customer_details table. A CTE is perfect for this multi-step process.
*/

WITH CustomerSpending AS (
    -- Step 1: Calculate total spending per customer
    SELECT
        CustomerID,
        SUM(Amount) AS TotalSpent
    FROM
        transactions
    GROUP BY
        CustomerID
)
-- Step 2: Join the aggregated data to the details table
SELECT
    cd.FirstName,
    cd.LastName,
    cs.TotalSpent
FROM
    customer_details cd
JOIN
    CustomerSpending cs ON cd.CustomerID = cs.CustomerID
WHERE
    cs.TotalSpent > 300
ORDER BY
    cs.TotalSpent DESC;



/*
Question: Find the second-most-expensive purchase for each customer.
Logic: We cannot write WHERE CustomerPriceRank = 2. We must first calculate the rank for all transactions and then filter.
*/

WITH RankedPurchases AS (
    SELECT
        CustomerID,
        TransactionID,
        Amount,
        -- Use a window function to rank purchases for each customer
        RANK() OVER (PARTITION BY CustomerID ORDER BY Amount DESC) AS PriceRank
    FROM
        transactions
)
SELECT
    rp.CustomerID,
    cd.FirstName,
    cd.LastName,
    rp.Amount,
    rp.PriceRank
FROM
    RankedPurchases rp
JOIN
    customer_details cd ON rp.CustomerID = cd.CustomerID
WHERE
    rp.PriceRank = 2
ORDER BY
    rp.CustomerID;


/*
Example 4: A CTE with a JOIN Inside It
Question: What was the total amount spent by customers from 'California' ('CA')?
Logic: Let's create a CTE that contains only the transactions made by customers in California. Then we can easily sum the amount from that CTE.

*/

WITH CaliforniaTransactions AS (
    -- The CTE itself can contain the join
    SELECT
        t.Amount
    FROM
        transactions t
    JOIN
        customer_details cd ON t.CustomerID = cd.CustomerID
    WHERE
        cd.State = 'CA'
)
SELECT
    SUM(Amount) AS TotalSpentInCalifornia
FROM
    CaliforniaTransactions;
