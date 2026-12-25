/*
===============================================================================
Dimensions Exploration
===============================================================================
Purpose:
    - To explore the structure of dimension tables.

SQL Functions Used:
    - DISTINCT
    - ORDER BY
===============================================================================
*/

-- Explore All Countries our Customers from
SELECT DISTINCT 
  country 
FROM gold.dim_customers
ORDER BY country;

-- Explore All Product Categories 'The Major Division'
SELECT DISTINCT 
  category, 
  subcategory, 
  product_name 
FROM gold.dim_products
ORDER BY category, subcategory, product_name;
