/*
Now we are going to rename our columns to more user-friendly names.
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
    ci.cst_id AS customer_id,
    ci.cst_key AS customer_number,
    ci.cst_firstname AS first_name,
    ci.cst_lastname AS last_name,
    ci.cst_marital_status AS marital_status,
CASE
    WHEN ci.cst_gndr <> 'n/a' THEN ci.cst_gndr
    ELSE COALESCE (ca.gen, 'n/a')
END AS gender,
    ci.cst_create_date AS create_date,
    ca.bdate AS birthdate,
    la.cntry AS country

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid

-- Now the next step: The 0rder of the colums 
-- Example the country is an important information and we want to have
-- it after the last_name.


-- Grouping up relevant colums together

SELECT 
    ci.cst_id AS customer_id,
    ci.cst_key AS customer_number,
    ci.cst_firstname AS first_name,
    ci.cst_lastname AS last_name,
    la.cntry AS country,
    ci.cst_marital_status AS marital_status,
CASE
    WHEN ci.cst_gndr <> 'n/a' THEN ci.cst_gndr
    ELSE COALESCE (ca.gen, 'n/a')
END AS gender,
    ca.bdate AS birthdate,
    ci.cst_create_date AS create_date

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid