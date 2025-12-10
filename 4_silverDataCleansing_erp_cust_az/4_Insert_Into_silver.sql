/*
Insert into Silver layer

We did not make any changes to the table structure (DDL).  
No new columns were added and no data types were changed.  

This means we can simply insert the cleaned and standardized data 
directly into our Silver layer table.
*/


INSERT INTO silver.erp_cust_az12(

    cid,
    bdate,
    gen 
)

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

-- Now lets have a final look of the table to make sure everything is working perfectly.

SELECT*
FROM silver.erp_cust_az12

-- Everything is perfectly fine. the type of transformation we did are
-- Invalid values
-- Data normization & missing values