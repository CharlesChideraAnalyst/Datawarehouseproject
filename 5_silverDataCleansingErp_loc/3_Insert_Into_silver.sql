/*
Insert into Silver layer

We did not make any changes to the table structure (DDL).  
No new columns were added and no data types were changed.  

This means we can simply insert the cleaned and standardized data 
directly into our Silver layer table.
*/

INSERT INTO silver.erp_loc_a101 (

cid,
cntry
)
SELECT 
REPLACE (cid, '-', '') AS cid,
CASE 
    WHEN TRIM(cntry) = 'DE' THEN 'Germany'
    WHEN TRIM(cntry) IN ('US', 'USA') THEN 'United States'
    WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'n/a'
    ELSE TRIM(cntry)
END cntry
FROM bronze.erp_loc_a101

-- Now we have inserted succesfully into the table and everything is safe.
-- The type of data transformation we done here is
-- First handled invalid values
-- secondly data normalization and missing values, and remove the unwated spaces.