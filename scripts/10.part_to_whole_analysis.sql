/* 
=====================================================================
Part-to_Whole / Proportion Analysis 
(Measure / Total Measure * 100 by Dimension)
=====================================================================
Purpose:
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute the most to overall sales.

SQL Functions Used:
    - SUM(): Aggregates values per category.
    - Window Functions: SUM() OVER() for the overall total.
=====================================================================
*/
-- Which Categories contribute the most to overall sales
WITH category_sales AS (
SELECT 
	p.category,
	SUM(s.sales_amount) AS total_sales
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
ON s.product_key = p.product_key 
GROUP BY p.category
)
SELECT
	category,
	total_sales,
	SUM(total_sales) OVER () overall_sales,
	CONCAT(ROUND((CAST(total_sales AS FLOAT) / SUM(total_sales) OVER ()) * 100, 2), '%') AS percent_of_total
FROM category_sales 
ORDER BY total_sales DESC;
