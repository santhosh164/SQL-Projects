CREATE DATABASE IF NOT EXISTS CUSTOMER_ANALYSIS; USE CUSTOMER_ANALYSIS;
DROP TABLE IF EXISTS CUSTOMER_PRODUCT;
DROP TABLE IF EXISTS CUSTOMER_INFO;
CREATE TABLE CUSTOMER_INFO (CustomerID INT PRIMARY KEY);
INSERT INTO CUSTOMER_INFO (CustomerID) VALUES 
(1), (2), (3), (4), (5),
(6), (7), (8), (9), (10),
(11), (12), (13), (14), (15),
(16), (17), (18), (19), (20);
CREATE TABLE CUSTOMER_PRODUCT (
ProductID INT,
ProductName VARCHAR(50) UNIQUE,
Category VARCHAR(50),
Price DECIMAL(10,2) CHECK (Price >= 0 OR Price IS NULL),
Stock INT DEFAULT 0,
CustomerID INT PRIMARY KEY,
CustomerName VARCHAR(100) NOT NULL,
City VARCHAR(50),
State VARCHAR(50),
Age INT CHECK (Age >= 18),
Gender VARCHAR(10) NOT NULL,
FOREIGN KEY (CustomerID) REFERENCES CUSTOMER_INFO(CustomerID)
);
INSERT INTO CUSTOMER_PRODUCT VALUES
(101, 'Laptop', 'Electronics', 55000, 20, 1, 'Rahul Sharma', 'Bangalore', 'Karnataka', 28, 'Male'),
(102, 'Mobile', 'Electronics', 25000, 35, 2, 'Priya Nair', 'Mysore', 'Karnataka', 25, 'Female'),
(103, 'Headphones', 'Accessories', 2000, 50, 3, 'Arun Kumar', 'Chennai', 'Tamil Nadu', 32, 'Male'),
(104, 'Keyboard', 'Accessories', 1500, 40, 4, 'Sneha Reddy', 'Hyderabad', 'Telangana', 29, 'Female'),
(105, 'Monitor', 'Electronics', 12000, 15, 5, 'Kiran Patel', 'Mumbai', 'Maharashtra', 35, 'Male'),
(106, 'Office Chair', 'Furniture', 8000, 10, 6, 'Divya Rao', 'Bangalore', 'Karnataka', 27, 'Female'),
(107, 'Study Table', 'Furniture', 6000, 12, 7, 'Ramesh Gupta', 'Pune', 'Maharashtra', 40, 'Male'),
(108, 'Wireless Mouse', 'Accessories', 800, 60, 8, 'Anjali Verma', 'Delhi', 'Delhi', 23, 'Female'),
(109, 'Printer', 'Electronics', 15000, 8, 9, 'Vikram Iyer', 'Chennai', 'Tamil Nadu', 31, 'Male'),
(110, 'Desk Lamp', 'Furniture', 1200, 25, 10, 'Meena Gowda', 'Mysore', 'Karnataka', 26, 'Female'),
(111, 'USB Hub', 'Accessories', 950, 45, 11, 'Sanjay Das', 'Kolkata', 'West Bengal', 38, 'Male'),
(112, 'Tablet', 'Electronics', 18000, 18, 12, 'Pooja Shah', 'Ahmedabad', 'Gujarat', 30, 'Female'),
(113, 'Bookshelf', 'Furniture', 7200, 9, 13, 'Naveen Shetty', 'Mangalore', 'Karnataka', 34, 'Male'),
(114, 'Webcam', 'Accessories', 3200, 22, 14, 'Lakshmi Menon', 'Kochi', 'Kerala', 42, 'Female'),
(115, 'Router', 'Electronics', 2800, 30, 15, 'Amit Singh', 'Jaipur', 'Rajasthan', 29, 'Male'),
(NULL, NULL, NULL, NULL, NULL, 16, 'Neha Joshi', 'Pune', 'Maharashtra', 24, 'Female'),
(NULL, NULL, NULL, NULL, NULL, 17, 'Farhan Ali', 'Hyderabad', 'Telangana', 33, 'Male'),
(NULL, NULL, NULL, NULL, NULL, 18, 'Kavya Hegde', 'Shimoga', 'Karnataka', 27, 'Female'),
(NULL, NULL, NULL, NULL, NULL, 19, 'Manoj Bhat', 'Udupi', 'Karnataka', 45, 'Male'),
(NULL, NULL, NULL, NULL, NULL, 20, 'Ritu Das', 'Kolkata', 'West Bengal', 36, 'Female');
SELECT * FROM CUSTOMER_PRODUCT;
SELECT * FROM CUSTOMER_PRODUCT WHERE ProductID IS NULL;
SELECT * FROM CUSTOMER_PRODUCT WHERE ProductID IS NOT NULL;
SELECT * FROM CUSTOMER_PRODUCT WHERE Age > 30;
SELECT * FROM CUSTOMER_PRODUCT WHERE City = 'Chennai' AND Gender = 'Male';
SELECT * FROM CUSTOMER_PRODUCT WHERE City = 'Chennai' OR City = 'Bangalore';
SELECT * FROM CUSTOMER_PRODUCT WHERE State IN ('Karnataka', 'Tamil Nadu');
SELECT CustomerName, City, Age FROM CUSTOMER_PRODUCT;
SELECT * FROM CUSTOMER_PRODUCT ORDER BY Age ASC;
SELECT * FROM CUSTOMER_PRODUCT ORDER BY Price DESC;
SELECT DISTINCT City FROM CUSTOMER_PRODUCT;
SELECT COUNT(*) AS Total_Customers FROM CUSTOMER_PRODUCT;
SELECT MIN(Price) AS Minimum_Price FROM CUSTOMER_PRODUCT;
SELECT SUM(Stock) AS Total_Stock FROM CUSTOMER_PRODUCT;
SELECT AVG(Price) AS Average_Price FROM CUSTOMER_PRODUCT;
SELECT * FROM CUSTOMER_PRODUCT WHERE Age BETWEEN 25 AND 35;
SELECT * FROM CUSTOMER_PRODUCT LIMIT 5;
SELECT Category, COUNT(*) AS Total_Products FROM CUSTOMER_PRODUCT WHERE ProductID IS NOT NULL GROUP BY Category;
SELECT Category, AVG(Price) AS Average_Price FROM CUSTOMER_PRODUCT WHERE ProductID IS NOT NULL GROUP BY Category HAVING AVG(Price) > 5000;
UPDATE CUSTOMER_PRODUCT SET Stock = 25 WHERE ProductID = 101;
DELETE FROM CUSTOMER_PRODUCT WHERE ProductID = 115;