/*
===============================================================================
Date Range Exploration
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/

-- Find the date of the first and last order
-- How many years, month and day of sales are available
SELECT 
	MIN(order_date) AS first_order_date, 
	MAX(order_date) AS last_order_date,
	DATEDIFF(year, MIN(order_date), MAX(order_date)) AS year_range_order,
	DATEDIFF(month, MIN(order_date), MAX(order_date)) AS month_range_order,
	DATEDIFF(day, MIN(order_date), MAX(order_date)) AS day_range_order
FROM gold.fact_sales;

-- Find the youngest and oldest customer based on birthdate
SELECT 
	MAX(birthdate) AS youngest_birthdate,
	DATEDIFF(year, MAX(birthdate), GETDATE()) AS youngest_age,
	MIN(birthdate) AS oldest_birthdate, 
	DATEDIFF(year, MIN(birthdate), GETDATE()) AS oldest_age,
	DATEDIFF(year, MIN(birthdate), MAX(birthdate)) AS age_gap
FROM gold.dim_customers;

