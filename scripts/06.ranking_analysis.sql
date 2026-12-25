/*
===============================================================================
Ranking Analysis
===============================================================================
Purpose:
    - To rank items (e.g., products, customers) based on performance or other metrics.
    - To identify top performers or laggards.

SQL Functions Used:
    - Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses: GROUP BY, ORDER BY
===============================================================================
*/

-- Which 5 products generate the highest revenue?
	SELECT TOP 5
		p.product_name, 
		SUM(s.sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.product_name
	ORDER BY SUM(s.sales_amount) DESC;

	SELECT * FROM (
		SELECT
			p.product_name, 
			SUM(s.sales_amount) AS total_revenue, 
			ROW_NUMBER() OVER (ORDER BY SUM(s.sales_amount) DESC) AS rank_products
		FROM gold.fact_sales AS s
		LEFT JOIN gold.dim_products AS p
		ON s.product_key = p.product_key
		GROUP BY p.product_name) t
	WHERE rank_products <= 5;


-- What are the 5 worst-performing products in terms of sales?
	SELECT TOP 5
		p.product_name, 
		SUM(s.sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
	GROUP BY p.product_name
	ORDER BY SUM(s.sales_amount) ASC;

	SELECT * FROM (
		SELECT
			p.product_name, 
			SUM(s.sales_amount) AS total_revenue, 
			ROW_NUMBER() OVER (ORDER BY SUM(s.sales_amount) ASC) AS rank_products
		FROM gold.fact_sales AS s
		LEFT JOIN gold.dim_products AS p
		ON s.product_key = p.product_key
		GROUP BY p.product_name) t
	WHERE rank_products <= 5;

-- Find the Top 10 Customers who have generated the highest revenue 
	SELECT TOP 10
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
	ORDER BY total_revenue DESC;

	SELECT TOP 10
		c.customer_key,
		c.first_name + ' ' + c.last_name AS customer_name,
		SUM(s.sales_amount) AS total_revenue
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c		
	ON s.customer_key = c.customer_key
	GROUP BY 
		c.customer_key,
		c.first_name + ' ' + c.last_name
	ORDER BY total_revenue DESC;

-- The 3 Customers with fewest orders placed
	SELECT TOP 3
		c.customer_key,
		c.first_name + ' ' + c.last_name AS customer_name,
		COUNT(DISTINCT order_number) AS total_orders
	FROM gold.fact_sales AS s
	LEFT JOIN gold.dim_customers AS c		
	ON s.customer_key = c.customer_key
	GROUP BY 
		c.customer_key,
		c.first_name + ' ' + c.last_name
	ORDER BY COUNT(DISTINCT order_number) ASC;
