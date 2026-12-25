/*
===============================================================================
Magnitude Analysis
===============================================================================
Purpose:
    - To quantify data and group results by specific dimensions.
    - For understanding data distribution across categories.

SQL Functions Used:
    - Aggregate Functions: SUM(), COUNT(), AVG()
    - GROUP BY, ORDER BY
    
Note :
    - Low Cardinality Dimension (Category, Country, Gender)
    - High Cardinality Dimension (Product, Customer)
===============================================================================
*/

-- Total Customers by Country 
	SELECT country, COUNT(customer_key) AS total_customer
	FROM gold.dim_customers
	GROUP BY country 
	ORDER BY COUNT(customer_key) DESC

-- Total Customers by Gender 
	SELECT gender, COUNT(customer_key) AS total_customer
	FROM gold.dim_customers
	GROUP BY gender
	ORDER BY COUNT(customer_key) DESC

-- Total Products by Category
	SELECT category, COUNT(product_key) AS total_products
	FROM gold.dim_products
	GROUP BY category
	ORDER BY COUNT(product_key) DESC

-- Average Cost each Category
	SELECT category, AVG(cost) AS avg_cost
	FROM gold.dim_products
	GROUP BY category
	ORDER BY COUNT(cost) DESC

-- Average Price by Product
	SELECT p.product_name, AVG(s.price) AS avg_price
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.product_name 
	ORDER BY AVG(s.price) DESC

-- Total Sales by Country 
	SELECT c.country, SUM(s.sales_amount) AS total_sales
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c
	ON s.customer_key = c.customer_key
	GROUP BY c.country
	ORDER BY c.country DESC

-- Total Sold Item by Category
	SELECT p.category, SUM(quantity) AS total_quantity
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.category
	ORDER BY p.category DESC

-- Total Revenue each Category
	SELECT 
		p.category, 
		SUM(s.sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.category
	ORDER BY SUM(s.sales_amount) DESC

-- Total Revenue each Customers
	SELECT 
		c.customer_key,
		c.first_name + ' ' + c.last_name AS customer_name, 
		SUM(s.sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c
	ON s.customer_key = c.customer_key
	GROUP BY 
		c.customer_key, 
		c.first_name + ' ' + c.last_name
	ORDER BY SUM(s.sales_amount) DESC

	SELECT 
		c.customer_key,
		c.first_name,
		c.last_name, 
		SUM(s.sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c
	ON s.customer_key = c.customer_key
	GROUP BY 
		c.customer_key,
		c.first_name, 
		c.last_name
	ORDER BY SUM(s.sales_amount) DESC

-- Distribution Sold Item across countries
	SELECT 
		c.country, 
		SUM(s.quantity) AS total_sold_items
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c
	ON s.customer_key = c.customer_key
	GROUP BY c.country
	ORDER BY SUM(s.quantity) DESC


