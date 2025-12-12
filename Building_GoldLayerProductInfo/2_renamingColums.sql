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
pn.prd_id AS product_id,
pn.prd_key AS product_number,
pn.prd_nm  AS product_name,
pn.cat_id AS category_id,
pc.cat AS category,
pc.subcat AS subcategory,
pc.maintenance AS maintenance,
pn.prd_cost AS cost,
pn.prd_line AS productline,
pn.prd_start_dt AS start_date

FROM silver.crm_prd_info AS pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
ON pn.cat_id = pc.id
WHERE prd_end_dt IS NULL -- Filtering our all histrical date

-- Now we have more friendly names for the columns and it looks nicer than before