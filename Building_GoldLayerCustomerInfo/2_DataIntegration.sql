/*
From our table below we have two gender informations 
one comes from the CRM and the another comes from the ERP

here we have to do data integration.
*/

-- Data Integration for gender colums from CRM and ERP source

SELECT DISTINCT

    ci.cst_gndr,
    ca.gen

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid
ORDER BY 1,2

-- Tthe two tables are giving different scenario. 
-- And Nulls that comes from joining that tables.

/*
To fix this issue, we need to speak with the source-system experts.
We must find out which table contains the correct “master” data:
is it the CRM or the ERP?

If they confirm that the CRM is the master source, it means the CRM
has the most accurate information. In that case, we will use the
correct gender values from the CRM table.
*/


-- Now lets build the integration.

SELECT DISTINCT

    ci.cst_gndr,
    ca.gen,
CASE
    WHEN ci.cst_gndr <> 'n/a' THEN ci.cst_gndr
    ELSE COALESCE (ca.gen, 'n/a')
END AS new_age
FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid
ORDER BY 1,2
-- Now the gender colums have been integrated into one useful result for better anaylsis.

-- Now we are going to add this query into our overall query

SELECT 
    ci.cst_id,
    ci.cst_key,
    ci.cst_firstname,
    ci.cst_lastname,
    ci.cst_marital_status,
CASE
    WHEN ci.cst_gndr <> 'n/a' THEN ci.cst_gndr
    ELSE COALESCE (ca.gen, 'n/a')
END AS new_age,
    ci.cst_create_date,
    ca.bdate,
    la.cntry

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid