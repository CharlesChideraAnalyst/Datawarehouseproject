/*
Here, we check the Country column.  
It has only a few possible values (low cardinality), so we need to make sure the data is consistent.

We will look for any spelling mistakes, abbreviations, or unwanted variations and standardize them
so all rows follow the same format.
*/


-- Data Standardization & Consistency

SELECT DISTINCT cntry 
FROM bronze.erp_loc_a101
ORDER BY cntry

/*
From the result, we can see several issues in the Country column:
- Some values are NULL  
- Some are empty strings  
- Some are full country names  
- Some are abbreviations  

This is not good for data quality.  
So we need to clean and transform the Country values to make them consistent.
*/


SELECT 
REPLACE (cid, '-', '') AS cid,
CASE 
    WHEN TRIM(cntry) = 'DE' THEN 'Germany'
    WHEN TRIM(cntry) IN ('US', 'USA') THEN 'United States'
    WHEN TRIM(cntry) = '' OR cntry IS NULL THEN 'n/a'
    ELSE TRIM(cntry)
END cntry
FROM bronze.erp_loc_a101
-- Now we have a clean result.