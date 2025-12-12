/*
Now we are going to rename our columns to more user-friendly names and also 
group the data by relevant colums.
This makes it easier for non-technical users and stakeholders to
understand the data without struggling with technical column names.

We will follow these simple rules:

1. Naming conventions:
   Use snake_case with lowercase letters and underscores (_) separating words.

2. Language:
   Use English for all column names.

3. Avoid reserved words:
   Do not use SQL reserved keywords as column names.
*/



SELECT
sd.sls_ord_num AS order_number,
pr.product_id,
cu.customer_key,
sd.sls_order_dt AS order_date,
sd.sls_ship_dt AS shipping_date,
sd.sls_due_dt AS due_date,
sd.sls_sales AS sales_amount,
sd.sls_quantity AS quantity,
sd.sls_price AS price
FROM silver.crm_sales_details sd
LEFT JOIN gold.dim_products pr
ON sd.sls_prd_key = pr.product_number
LEFT JOIN gold.dim_customer cu 
ON sd.sls_cust_id = cu.customer_id

-- Now our table have a friendly name and we also group related values
-- Dimension Keys
-- Dates: dates 
-- Measures: measures and metric from Fact