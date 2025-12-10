/*
Data standardization and consistency check for the Gender column.

We need to review the values in the Gender column to confirm if they have
low cardinality (unique values).  
After checking, we will clean and standardize them so the data is consistent
and easy to work with.
*/

-- Data stnadardization & Consistency
SELECT DISTINCT gen
FROM bronze.erp_cust_az12
-- From this result, our data doesnt really look good
-- we have NULL, M, Female, F, empty string. So we need to clean it up in order
-- to have only three values, Male, Female, N/A

SELECT DISTINCT
gen,
CASE
    WHEN UPPER(TRIM (gen)) IN ('F', 'Female') THEN 'Female'
    WHEN UPPER(TRIM (gen)) IN ('M', 'Male') THEN 'Male'
    ELSE 'n/a'
END as gen
FROM bronze.erp_cust_az12
-- Now we are standardized the data for the gender and its now consistent.


SELECT

CASE 
    WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LENGTH(cid) - 3)
    ELSE cid
END AS cid,

CASE 
    WHEN bdate > CURRENT_DATE THEN NULL
    ELSE bdate
END AS bdate,

CASE
    WHEN UPPER(TRIM (gen)) IN ('F', 'Female') THEN 'Female'
    WHEN UPPER(TRIM (gen)) IN ('M', 'Male') THEN 'Male'
    ELSE 'n/a'
END as gen
FROM bronze.erp_cust_az12
-- Now this is a clean table waiting to be inserted into our table.
