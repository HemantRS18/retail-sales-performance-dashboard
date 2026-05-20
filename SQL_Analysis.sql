CREATE DATABASE retail_sales;

USE retail_sales;

DROP TABLE sales_data;
DROP TABLE IF EXISTS sales_data;


CREATE TABLE sales_data (
    Row_ID INT,
    Order_ID VARCHAR(50),
    Order_Date VARCHAR(50),
    Ship_Date VARCHAR(50),
    Ship_Mode VARCHAR(100),
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    Postal_Code INT,
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(10,2)
);


SELECT * FROM sales_data LIMIT 10;


#SQL BUSINESS QUERIES

#Total Sales
SELECT SUM(Sales) AS Total_Sales
FROM sales_data;

#Total Profit
SELECT SUM(Profit) AS Total_Profit
FROM sales_data;

#Sales by Region
SELECT Region,
       SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region
ORDER BY Total_Sales DESC;

#Profit by Category
SELECT Category,
       SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY Category
ORDER BY Total_Profit DESC;

#Top 10 Products by Sales
SELECT 'Product Name',
       SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY 'Product Name'
ORDER BY Total_Sales DESC
LIMIT 10;

#Top Customers by Sales
SELECT 'Customer Name',
       SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY 'Customer Name'
ORDER BY Total_Sales DESC
LIMIT 10;

#Sales by Segment
SELECT Segment,
       SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Segment;

#Average Discount by Category
SELECT Category,
       AVG(Discount) AS Avg_Discount
FROM sales_data
GROUP BY Category;

#Monthly Sales Trend
SELECT DATE_FORMAT('Order Date', '%Y-%m') AS Month,
       SUM(Sales) AS Monthly_Sales
FROM sales_data
GROUP BY Month
ORDER BY Month;

