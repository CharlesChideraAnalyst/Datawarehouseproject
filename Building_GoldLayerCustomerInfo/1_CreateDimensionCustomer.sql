/*Create Dimension Customer. 
This is the final stage and we are going to provide data to be consumed by reporting and analytics. 
And this time we will not be building tables, we will be using views. 
So that means we will not be having like store procedure or any load process to the gold layer. 
All what we are doing here is only data transformation.  And the focus of the data is going to be
1.	Data integration
2.	Data aggregation 
3.	Business logic & rules
And for the data model we will be doing Start Schema.

*/

SELECT *
FROM silver.crm_cust_info

-- and now we will be selecting the colums that we will be needing 
-- to be presented in the gold layer


SELECT 
ci.cst_id,
ci.cst_key,
ci.cst_key,
ci.cst_key,
ci.cst_firstname,
ci.cst_lastname,
ci.cst_marital_status,
ci.cst_gndr,
ci.cst_create_date
FROM silver.crm_cust_info AS ci
-- Joinning this table with other tables we will be using the left Join

SELECT 
    ci.cst_id,
    ci.cst_key,
    ci.cst_firstname,
    ci.cst_lastname,
    ci.cst_marital_status,
    ci.cst_gndr,
    ci.cst_create_date,
    ca.bdate,
    ca.gen

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid

-- Also we will be joing this table with erp location tables using the left join.
SELECT 
    ci.cst_id,
    ci.cst_key,
    ci.cst_firstname,
    ci.cst_lastname,
    ci.cst_marital_status,
    ci.cst_gndr,
    ci.cst_create_date,
    ca.bdate,
    ca.gen,
    la.cntry

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid

-- Now with this we have join all the three tables.
-- And we have also picked all the colums that we want in this object. 
-- And we have also collected all the customer informations that we have from our two sources system.

-- Now to confirm that my tables are joined correctly and i dont have any duplicate

SELECT cst_id, COUNT (*) 
FROM(

SELECT 
    ci.cst_id,
    ci.cst_key,
    ci.cst_firstname,
    ci.cst_lastname,
    ci.cst_marital_status,
    ci.cst_gndr,
    ci.cst_create_date,
    ca.bdate,
    ca.gen,
    la.cntry

FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca 
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 AS la
ON ci.cst_key = la.cid
)
GROUP BY cst_id
HAVING count (*) >1
-- This query try to find our whether we have any duplicate in the primary key
-- Good we dont have any duplicate and the joined table didnt cause any issues.

