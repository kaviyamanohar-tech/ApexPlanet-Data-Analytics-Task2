-- ========================================
-- Task 2: SQL for Data Extraction
-- ========================================

-- ========================================
-- Basic SQL Queries
-- ========================================

-- 1. SELECT
SELECT *FROM Superstore;

-- 2. WHERE
SELECT *FROM Superstore
WHERE Segment='Consumer';

-- 3. ORDER BY
SELECT *FROM Superstore
ORDER BY Sales DESC;

-- 4. LIMIT
SELECT *FROM Superstore
LIMIT 5;

-- 5. GROUP BY
SELECT Category, SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Category;

-- 6. HAVING
SELECT Category, SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Category
HAVING SUM(Sales) > 500000;

-- 7. JOIN
CREATE TABLE Region_Manager ( 
	Region TEXT,
	Manager TEXT);
INSERT INTO Region_Manager (Region,Manager) VALUES
('East','Alice'),
('West','Bob'),
('Central','Charlie'),
('South','David');
SELECT *FROM Region_Manager;

SELECT Superstore.Region, Superstore.Sales, Region_Manager.Manager
FROM Superstore
INNER JOIN Region_Manager
ON Superstore.Region=Region_Manager.Region;

-- ========================================
-- Advanced SQL Queries
-- ========================================

-- 8. Subquery
SELECT *FROM Superstore
WHERE Sales>
( 
	SELECT AVG(Sales)
	FROM Superstore region
);

-- 9. CTE
WITH CategorySales AS
(
	SELECT Category, SUM(Sales) AS TotalSales
	FROM Superstore
	GROUP BY Category
)
SELECT *FROM CategorySales;

-- 10. Window Function
SELECT Category, Sales, ROW_NUMBER() OVER 
(ORDER BY Sales DESC) AS RowNum
FROM Superstore;

SELECT Category, Sales, RANK() OVER 
(ORDER BY Sales DESC) AS SalesRank
FROM Superstore;

SELECT "Order Date", Sales, LAG(Sales) OVER 
(ORDER BY "Order Date") AS PreviousSales
FROM Superstore;

SELECT "Order Date", Sales, LEAD(Sales) OVER 
(ORDER BY "Order Date") AS NextSales
FROM Superstore;

-- 11. View
CREATE VIEW HighSales AS 
SELECT *FROM Superstore
WHERE Sales > 1000;

SELECT *FROM HighSales;

-- ========================================
-- Business SQL Queries
-- ========================================

-- Business Question 1: What is the total sales for each category?

SELECT Category, SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Category;

-- Business Quesion 2: What are the top 5 products by sales?

SELECT "Product Name", SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 5;

-- Business Question 3: What is the total sales in each region?

SELECT Region, SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Region;

-- Business Question 4: Which customer generated the highest sales?

SELECT "Customer Name", SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;

-- Business Question 5: What is the total profit for each category?

SELECT Category, SUM(Profit) AS Total_Profit
FROM Superstore
GROUP BY Category;

-- Business Question 6: Which sub-categories have the highest profit?

SELECT "Sub-Category", SUM(Profit) AS Total_Profit
FROM Superstore
GROUP BY "Sub-Category"
ORDER BY Total_Profit DESC;

-- Business Question 7: What is the average discount for each category?

SELECT Category, AVG(Discount) AS Average_Discount
FROM Superstore
GROUP BY Category;

-- Business Question 8: How many orders were shipped using each ship mode?
SELECT "Ship Mode", COUNT(*) AS Total_Orders
FROM Superstore
GROUP BY "Ship Mode";

-- Business Question 9: Which states have the highest sales?

SELECT State, SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

-- Business Question 10: What are the monthly sales?

SELECT strftime('%Y-%m', "Order Date") AS Month,
       SUM(Sales) AS Total_Sales
FROM Superstore
GROUP BY Month
ORDER BY Month;