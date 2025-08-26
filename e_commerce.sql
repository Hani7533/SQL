CREATE DATABASE e_commerce ;

USE e_commerce;

CREATE TABLE products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Brand VARCHAR(50),
    Description VARCHAR(255),
    SupplierID INT,
    SupplierName VARCHAR(100),
    DateAdded DATE,
    BasePrice DECIMAL(10, 2), -- The original price or MSRP
    Color VARCHAR(30)
);

INSERT INTO products (ProductID, ProductName, Category, Brand, Description, SupplierID, SupplierName, DateAdded, BasePrice, Color) VALUES
(101, 'Quantum Laptop Pro', 'Electronics', 'TechCore', 'High-performance laptop for professionals.', 1, 'Global Electronics Inc.', '2022-08-15', 1200.00, 'Silver'),
(102, 'AcousticBliss Headphones', 'Electronics', 'AudioPhonic', 'Noise-cancelling over-ear headphones.', 1, 'Global Electronics Inc.', '2022-09-01', 250.00, 'Black'),
(103, 'ErgoComfort Office Chair', 'Furniture', 'SitWell', 'Ergonomic chair with lumbar support.', 2, 'Office Solutions Ltd.', '2022-07-20', 350.00, 'Gray'),
(104, 'Classic Cotton T-Shirt', 'Apparel', 'WearFit', '100% premium cotton t-shirt.', 3, 'Fashion Forward Co.', '2023-01-10', 25.00, 'White'),
(105, 'SmartHome Hub X', 'Electronics', 'Connectify', 'Central hub to control all your smart devices.', 1, 'Global Electronics Inc.', '2022-11-05', 150.00, 'White'),
(106, 'The Silent Forest', 'Books', 'PageTurners', 'A thrilling mystery novel.', 4, 'Readers Emporium', '2023-02-20', 15.99, 'N/A'),
(107, 'ProBlend Kitchen Blender', 'Home & Kitchen', 'BlendMaster', 'High-speed blender for smoothies and soups.', 5, 'KitchenWiz', '2022-10-12', 99.99, 'Red'),
(108, 'TrailRunner Hiking Boots', 'Apparel', 'TrekGear', 'Waterproof boots for all-terrain hiking.', 3, 'Fashion Forward Co.', '2022-06-30', 130.00, 'Brown'),
(109, 'Galaxy Explorer Telescope', 'Hobbies', 'StarGaze', 'Beginner telescope for amateur astronomers.', 6, 'Hobby Universe', '2023-03-01', 220.00, 'Blue'),
(110, 'YogaFlow Mat', 'Sports', 'ZenLife', 'Eco-friendly, non-slip yoga mat.', 7, 'ActiveStyle Goods', '2022-12-18', 40.00, 'Green'),
(111, 'Quantum Laptop Air', 'Electronics', 'TechCore', 'Lightweight laptop for students and travel.', 1, 'Global Electronics Inc.', '2023-01-25', 950.00, 'Gray'),
(112, 'Silk-Soft Dress Shirt', 'Apparel', 'WearFit', 'Wrinkle-free dress shirt for formal occasions.', 3, 'Fashion Forward Co.', '2023-04-11', 55.00, 'Blue'),
(113, 'Chef’s Choice Knife Set', 'Home & Kitchen', 'BladeCraft', 'Professional-grade 8-piece knife set.', 5, 'KitchenWiz', '2022-09-22', 180.00, 'Silver'),
(114, 'AcousticPop Earbuds', 'Electronics', 'AudioPhonic', 'Wireless earbuds with long battery life.', 1, 'Global Electronics Inc.', '2023-03-15', 89.99, 'White'),
(115, 'CozyNights Down Comforter', 'Furniture', 'SleepWell', 'All-season goose down comforter.', 2, 'Office Solutions Ltd.', '2022-11-30', 250.00, 'White'),
(116, 'The Last Voyage', 'Books', 'PageTurners', 'A historical fiction bestseller.', 4, 'Readers Emporium', '2022-05-19', 14.99, 'N/A'),
(117, 'RunLite Running Shoes', 'Apparel', 'TrekGear', 'Lightweight shoes for marathon runners.', 3, 'Fashion Forward Co.', '2023-02-01', 110.00, 'Black'),
(118, 'GamerZ Keyboard RGB', 'Electronics', 'TechCore', 'Mechanical keyboard with customizable RGB.', 1, 'Global Electronics Inc.', '2022-12-01', 115.00, 'Black'),
(119, 'Modern Art Print', 'Hobbies', 'ArtHouse', 'Abstract wall art for modern homes.', 6, 'Hobby Universe', '2023-05-02', 75.00, 'Multicolor'),
(120, 'EspressoGo Coffee Machine', 'Home & Kitchen', 'BlendMaster', 'Compact espresso machine for home baristas.', 5, 'KitchenWiz', '2023-01-05', 300.00, 'Silver');

CREATE TABLE product_metrics (
    ProductID INT PRIMARY KEY,
    UnitsSold INT,
    StockQuantity INT,
    AverageRating DECIMAL(3, 2), -- Rating out of 5.00
    NumberOfReviews INT,
    LastSaleDate DATE,
    CurrentPrice DECIMAL(10, 2), -- The current selling price (could be on sale)
    DiscountPercentage DECIMAL(5, 2), -- The discount from BasePrice
    RestockDate DATE, -- The next scheduled restock date (can be NULL)
    PageViews INT,
    FOREIGN KEY (ProductID) REFERENCES products(ProductID) -- Establishes the link
);

INSERT INTO product_metrics (ProductID, UnitsSold, StockQuantity, AverageRating, NumberOfReviews, LastSaleDate, CurrentPrice, DiscountPercentage, RestockDate, PageViews) VALUES
(101, 1500, 50, 4.80, 750, '2023-10-25', 1150.00, 0.04, '2023-11-15', 35000),
(102, 3200, 120, 4.60, 1800, '2023-10-26', 250.00, 0.00, '2023-11-20', 68000),
(103, 800, 30, 4.70, 420, '2023-10-22', 350.00, 0.00, NULL, 15000),
(104, 10500, 500, 4.50, 3200, '2023-10-26', 20.00, 0.20, '2023-11-10', 95000),
(105, 1250, 80, 4.30, 600, '2023-10-24', 129.99, 0.13, NULL, 28000),
(106, 5000, 200, 4.80, 2500, '2023-10-25', 15.99, 0.00, '2023-11-30', 45000),
(107, 2100, 65, 4.90, 1100, '2023-10-26', 89.99, 0.10, '2023-11-18', 42000),
(108, 950, 45, 4.60, 550, '2023-10-20', 130.00, 0.00, '2023-12-05', 18000),
(109, 300, 15, 4.20, 150, '2023-09-15', 200.00, 0.09, NULL, 9000),
(110, 4500, 300, 4.70, 1900, '2023-10-26', 35.00, 0.13, '2023-11-25', 55000),
(111, 600, 70, 4.50, 250, '2023-10-18', 950.00, 0.00, '2023-11-15', 25000),
(112, 2800, 150, 4.40, 900, '2023-10-24', 45.00, 0.18, '2023-11-22', 40000),
(113, 700, 25, 4.90, 450, '2023-10-19', 180.00, 0.00, '2023-12-10', 12000),
(114, 6200, 250, 4.30, 2800, '2023-10-26', 79.99, 0.11, '2023-11-20', 85000),
(115, 450, 20, 4.60, 220, '2023-09-28', 225.00, 0.10, NULL, 11000),
(116, 8000, 400, 4.70, 4100, '2023-10-25', 12.99, 0.13, '2023-11-30', 72000),
(117, 1800, 90, 4.50, 850, '2023-10-23', 110.00, 0.00, NULL, 33000),
(118, 1100, 5, 4.80, 650, '2023-10-26', 115.00, 0.00, '2023-11-15', 29000),
(119, 250, 10, 4.10, 120, '2023-08-30', 75.00, 0.00, NULL, 6000),
(120, 900, 40, 4.70, 500, '2023-10-25', 249.99, 0.17, '2023-12-01', 21000);


-- Verify the data has been loaded correctly
SELECT * FROM products;
SELECT * FROM product_metrics;


