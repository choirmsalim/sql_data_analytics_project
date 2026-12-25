/*
===============================================================================
Measures Exploration (Key Metrics)
===============================================================================
Purpose:
    - To calculate aggregated metrics (e.g., totals, averages) for quick insights.
    - To identify overall trends or spot anomalies.

SQL Functions Used:
    - COUNT(), SUM(), AVG()
===============================================================================
*/

-- Find the Total Sales
SELECT SUM(sales_amount) AS total_sales FROM gold.fact_sales;

-- Find how many items are sold 
SELECT SUM(quantity) AS total_quantity FROM gold.fact_sales;

-- Find average selling price
SELECT AVG(price) AS avg_price FROM gold.fact_sales;

-- Find Total number of Orders
SELECT COUNT(*) AS total_orders FROM gold.fact_sales;
SELECT COUNT(order_number) AS total_orders FROM gold.fact_sales;
SELECT COUNT(DISTINCT order_number) AS total_orders FROM gold.fact_sales;

-- Find Total number of Products
SELECT COUNT(product_key) AS total_products FROM gold.dim_products;
SELECT COUNT(DISTINCT product_key) AS total_products FROM gold.dim_products;
SELECT COUNT(product_name) AS total_products FROM gold.dim_products;
SELECT COUNT(DISTINCT product_name) AS total_products FROM gold.dim_products;

-- Find Total number of Customers
SELECT COUNT(customer_key) AS total_customers FROM gold.dim_customers;
SELECT COUNT(DISTINCT customer_key) AS total_customers FROM gold.dim_customers;

-- Find Total number of Customers that has placed an order
SELECT COUNT(DISTINCT customer_key) AS total_customers FROM gold.fact_sales;

-- Generate a report that shows all key metrics of the business
SELECT 'Total Sales' AS Measure_Name, SUM(sales_amount) AS Measure_Value FROM gold.fact_sales
UNION ALL
SELECT 'Total Quantity' AS Measure_Name, SUM(quantity) AS Measure_Value FROM gold.fact_sales
UNION ALL
SELECT 'Average Price' AS Measure_Name, AVG(price) AS Measure_Value FROM gold.fact_sales
UNION ALL
SELECT 'Total Number Orders' AS Measure_Name, COUNT(DISTINCT order_number) AS Measure_Value FROM gold.fact_sales
UNION ALL
SELECT 'Total Number Products' AS Measure_Name, COUNT(DISTINCT product_key) AS Measure_Value FROM gold.fact_sales
UNION ALL
SELECT 'Total Number Customers' AS Measure_Name, COUNT(DISTINCT customer_key) AS Measure_Value FROM gold.fact_sales;
