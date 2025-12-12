/*
Now we need to answer a simple question:
Is this table a **dimension** table or a **fact** table?

A dimension table stores descriptive information about something.
In this case, all the columns in this table describe details about the customer,
so this table is a **dimension table**.

For the primary key of this dimension table, we will create a new key inside
the data warehouse. This is called a **surrogate key**.

A surrogate key is a system-generated unique number given to each record.
It helps us:
- Keep every record unique
- Control how tables connect inside the data model
- Avoid depending on the source system's keys (which may change or have issues)

*/

-- We will create this surrogate key using a window function called `ROW_NUMBER()`

SELECT 
    ROW_NUMBER () OVER (ORDER BY cst_id) AS customer_key,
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

-- We have created the surrogate key and this is going to be use to connect the data model