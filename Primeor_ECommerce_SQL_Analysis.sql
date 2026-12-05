-- Create the database (already completed)
--CREATE DATABASE Primeor_ECommerce

-- Select the database
USE [Primeor_ECommerce]

-- Number of Records
SELECT COUNT(*) AS Total_Records
FROM [dbo].[Ecommerce_Orders]

SELECT TOP 10 * 
FROM [dbo].[Ecommerce_Orders]

-- Top 10 Most Profitable Products
SELECT TOP 10 product_name, SUM(profit) AS Total_Profit
FROM [dbo].[Ecommerce_Orders]
GROUP BY product_name
ORDER BY Total_Profit desc

-- Top 10 Customers by Sales
SELECT TOP 10 customer_name, sum(sales) AS Total_Sales
FROM [dbo].[Ecommerce_Orders]
GROUP BY customer_name
ORDER BY Total_Sales desc

-- Total Sales by Region
SELECT region, sum(sales) AS Total_Sales
FROM [dbo].[Ecommerce_Orders]
GROUP BY region
ORDER BY Total_Sales desc

-- Average Profit by Product Category
SELECT category, AVG(profit) AS Average_Profit
FROM [dbo].[Ecommerce_Orders]
GROUP BY category
ORDER BY Average_Profit desc

-- Product Category with the Highest Average Discount
SELECT top 1 category, AVG(discount) AS Average_Discount
FROM [dbo].[Ecommerce_Orders]
GROUP BY category
ORDER BY AVG(discount) desc

-- Transactions with Negative Profit
SELECT *
FROM [dbo].[Ecommerce_Orders]
WHERE profit < 0

-- Monthly Sales Trend
SELECT YEAR(order_date) AS Sales_Year, MONTH(order_date) Sales_Month, SUM(sales) AS Total_Sales
FROM [dbo].[Ecommerce_Orders]
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY Sales_Year, Sales_Month

-- Total Revenue by Market
SELECT market, SUM(sales) Total_Revenue
FROM [dbo].[Ecommerce_Orders]
GROUP BY market
ORDER BY Total_Revenue desc

-- Top 10 Most Profitable Sub-Categories
SELECT TOP 10 sub_category, SUM(profit) Total_Profit
FROM [dbo].[Ecommerce_Orders]
GROUP BY sub_category
ORDER BY Total_Profit desc

-- Shipping Mode Usage
SELECT ship_mode, COUNT(*) Total_Orders
FROM [dbo].[Ecommerce_Orders]
GROUP BY ship_mode
ORDER BY Total_Orders desc
