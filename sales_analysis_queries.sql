-- Sales Analysis Queries

-- Total Sales
SELECT SUM(Sales) AS total_sales
FROM sales_data;

-- Average Sales
SELECT AVG(Sales) AS avg_sales
FROM sales_data;

-- Sales by Region
SELECT Region, SUM(Sales) AS total_sales
FROM sales_data
GROUP BY Region
ORDER BY total_sales DESC;

-- Sales by Segment
SELECT Segment, SUM(Sales) AS total_sales
FROM sales_data
GROUP BY Segment
ORDER BY total_sales DESC;

-- Top Products
SELECT `Product Name`, SUM(Sales) AS total_sales
FROM sales_data
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;