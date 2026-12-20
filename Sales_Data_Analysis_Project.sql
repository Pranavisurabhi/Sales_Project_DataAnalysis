CREATE DATABASE Sales_Analysis;
USE Sales_Analysis;
CREATE TABLE sales (
    Order_ID VARCHAR(20),
    Order_Date DATE,
    Customer_Name VARCHAR(100),
    City VARCHAR(50),
    Salesperson VARCHAR(50),
    Product VARCHAR(50),
    Category VARCHAR(50),
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Discount DECIMAL(5,2),
    Sales_Amount DECIMAL(12,2),
    Profit DECIMAL(12,2),
    Payment_Mode VARCHAR(50),
    Sales_Channel VARCHAR(50)
);

SELECT COUNT(*)
FROM sales;
SELECT *
FROM sales
LIMIT 10;
DESCRIBE sales;
SELECT DISTINCT City
FROM sales;
SELECT DISTINCT Category
FROM sales;
SELECT DISTINCT Payment_Mode
FROM sales;
SELECT DISTINCT Sales_Channel
FROM sales;
-- 1. Orders from Hyderabad
SELECT *
FROM sales
WHERE City = 'Hyderabad';

-- 2. Orders with sales above 5000
SELECT *
FROM sales
WHERE Sales_Amount > 5000;

-- 3. Orders with profit above 1000
SELECT *
FROM sales
WHERE Profit > 1000;

-- 4. Sort sales from highest to lowest
SELECT *
FROM sales
ORDER BY Sales_Amount DESC;

-- 5. Display top 10 profitable orders
SELECT *
FROM sales
ORDER BY Profit DESC
LIMIT 10;

-- 6. Orders with quantity greater than 5
SELECT *
FROM sales
WHERE Quantity > 5;

-- 1. Total sales
SELECT SUM(Sales_Amount) AS Total_Sales
FROM sales;

-- 2. Total profit
SELECT SUM(Profit) AS Total_Profit
FROM sales;

-- 3. Average sales
SELECT AVG(Sales_Amount) AS Average_Sales
FROM sales;

-- 4. Maximum sales
SELECT MAX(Sales_Amount) AS Maximum_Sales
FROM sales;

-- 5. Minimum sales
SELECT MIN(Sales_Amount) AS Minimum_Sales
FROM sales;

-- 6. Total quantity sold
SELECT SUM(Quantity) AS Total_Quantity
FROM sales;

-- 7. Number of unique customers
SELECT COUNT(DISTINCT Customer_Name) AS Unique_Customers
FROM sales;

-- 1. Total sales by city
SELECT City, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY City
ORDER BY Total_Sales DESC;

-- 2. Total profit by city
SELECT City, SUM(Profit) AS Total_Profit
FROM sales
GROUP BY City
ORDER BY Total_Profit DESC;

-- 3. Sales by product
SELECT Product, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Product
ORDER BY Total_Sales DESC;

-- 4. Profit by category
SELECT Category, SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Category
ORDER BY Total_Profit DESC;

-- 5. Sales by salesperson
SELECT Salesperson, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Salesperson
ORDER BY Total_Sales DESC;

-- 6. Sales by payment mode
SELECT Payment_Mode, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Payment_Mode
ORDER BY Total_Sales DESC;

-- 7. Sales by sales channel
SELECT Sales_Channel, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Sales_Channel
ORDER BY Total_Sales DESC;

-- 8. Number of orders by city
SELECT City, COUNT(*) AS Total_Orders
FROM sales
GROUP BY City
ORDER BY Total_Orders DESC;

-- 1. Cities with sales above 50000
SELECT City, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY City
HAVING SUM(Sales_Amount) > 50000;

-- 2. Products with total profit above 10000
SELECT Product, SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Product
HAVING SUM(Profit) > 10000;

-- 3. Salespeople with more than 100 orders
SELECT Salesperson, COUNT(*) AS Total_Orders
FROM sales
GROUP BY Salesperson
HAVING COUNT(*) > 100;

-- 1. Earliest order date
SELECT MIN(Order_Date) AS First_Order
FROM sales;

-- 2. Latest order date
SELECT MAX(Order_Date) AS Last_Order
FROM sales;

-- 3. Sales by year
SELECT YEAR(Order_Date) AS Sales_Year,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY YEAR(Order_Date);

-- 4. Sales by month
SELECT MONTH(Order_Date) AS Sales_Month,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;

-- 5. Monthly sales with year
SELECT YEAR(Order_Date) AS Sales_Year,
       MONTH(Order_Date) AS Sales_Month,
       SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Sales_Year, Sales_Month;

-- 1. Classify sales amount
SELECT Order_ID, Sales_Amount,
CASE
    WHEN Sales_Amount >= 10000 THEN 'High Sales'
    WHEN Sales_Amount >= 5000 THEN 'Medium Sales'
    ELSE 'Low Sales'
END AS Sales_Category
FROM sales;

-- 2. Classify profit
SELECT Order_ID, Profit,
CASE
    WHEN Profit >= 2000 THEN 'High Profit'
    WHEN Profit >= 1000 THEN 'Medium Profit'
    ELSE 'Low Profit'
END AS Profit_Category
FROM sales;

-- 3. Count high, medium and low sales
SELECT
CASE
    WHEN Sales_Amount >= 10000 THEN 'High Sales'
    WHEN Sales_Amount >= 5000 THEN 'Medium Sales'
    ELSE 'Low Sales'
END AS Sales_Category,
COUNT(*) AS Total_Orders
FROM sales
GROUP BY Sales_Category;

-- 1. Orders above average sales
SELECT *
FROM sales
WHERE Sales_Amount >
    (SELECT AVG(Sales_Amount) FROM sales);

-- 2. Orders with profit above average profit
SELECT *
FROM sales
WHERE Profit >
    (SELECT AVG(Profit) FROM sales);

-- 3. Products with sales above average order sales
SELECT Product, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Product
HAVING SUM(Sales_Amount) >
    (SELECT AVG(Sales_Amount) FROM sales);
    
    -- 1. Check total records
SELECT COUNT(*) FROM sales;

-- 2. Check duplicate Order_ID values
SELECT Order_ID, COUNT(*) AS Duplicate_Count
FROM sales
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- 3. Check missing customer names
SELECT COUNT(*) AS Missing_Customers
FROM sales
WHERE Customer_Name IS NULL
   OR TRIM(Customer_Name) = '';

-- 4. Check missing city names
SELECT COUNT(*) AS Missing_Cities
FROM sales
WHERE City IS NULL OR TRIM(City) = '';

-- 5. Check negative quantities
SELECT *
FROM sales
WHERE Quantity < 0;

-- 6. Check negative sales amounts
SELECT *
FROM sales
WHERE Sales_Amount < 0;

-- 7. Check negative unit prices
SELECT *
FROM sales
WHERE Unit_Price < 0;

-- 8. Check negative profit
SELECT *
FROM sales
WHERE Profit < 0;

-- 1. Rank cities based on sales
SELECT City, Total_Sales,
RANK() OVER (ORDER BY Total_Sales DESC) AS Sales_Rank
FROM (
    SELECT City, SUM(Sales_Amount) AS Total_Sales
    FROM sales
    GROUP BY City
) AS City_Sales;

-- 2. Rank products based on profit
SELECT Product, Total_Profit,
DENSE_RANK() OVER (ORDER BY Total_Profit DESC) AS Profit_Rank
FROM (
    SELECT Product, SUM(Profit) AS Total_Profit
    FROM sales
    GROUP BY Product
) AS Product_Profit;

-- 3. Running total of sales by order date
SELECT Order_Date,
       SUM(Sales_Amount) AS Daily_Sales,
       SUM(SUM(Sales_Amount)) OVER (
           ORDER BY Order_Date
       ) AS Running_Total
FROM sales
GROUP BY Order_Date;

-- 4. Compare each order with average sales
SELECT Order_ID, Sales_Amount,
       AVG(Sales_Amount) OVER () AS Average_Sales
FROM sales;

-- 1. Which city generated the highest sales?
SELECT City, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 1;

-- 2. Which product generated the highest profit?
SELECT Product, SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Product
ORDER BY Total_Profit DESC
LIMIT 1;

-- 3. Which salesperson generated the highest sales?
SELECT Salesperson, SUM(Sales_Amount) AS Total_Sales
FROM sales
GROUP BY Salesperson
ORDER BY Total_Sales DESC
LIMIT 1;

-- 4. Which category sold the most quantity?
SELECT Category, SUM(Quantity) AS Total_Quantity
FROM sales
GROUP BY Category
ORDER BY Total_Quantity DESC
LIMIT 1;

-- 5. What is the overall profit percentage?
SELECT
    ROUND(SUM(Profit) / NULLIF(SUM(Sales_Amount), 0) * 100, 2)
    AS Profit_Percentage
FROM sales;

-- 6. What is the average order value?
SELECT ROUND(AVG(Sales_Amount), 2) AS Average_Order_Value
FROM sales;

-- 7. Which payment mode is most frequently used?
SELECT Payment_Mode, COUNT(*) AS Usage_Count
FROM sales
GROUP BY Payment_Mode
ORDER BY Usage_Count DESC
LIMIT 1;

-- 8. Compare sales by channel
SELECT Sales_Channel,
       SUM(Sales_Amount) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM sales
GROUP BY Sales_Channel;