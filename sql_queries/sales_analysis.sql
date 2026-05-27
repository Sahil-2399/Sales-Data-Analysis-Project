CREATE DATABASE sales_analysis;
USE sales_analysis;

SELECT * FROM superstore LIMIT 10;

#Top 10 Products by Sales

SELECT `Product Name`,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

# Region-wise Profit

SELECT Region,
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

# Category-wise Sales

SELECT Category,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

# Monthly Sales Trend

SELECT MONTH(order_date_new) AS Month_Number,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Month_Number
ORDER BY Month_Number;

# Top Customers

SELECT `Customer Name`,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;