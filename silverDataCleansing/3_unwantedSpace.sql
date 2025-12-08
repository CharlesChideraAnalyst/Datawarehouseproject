/* ================================================================
   SILVER LAYER – DATA QUALITY CHECK
   REMOVE UNWANTED SPACES IN STRING VALUES

   Some string columns may have extra spaces at the beginning or
   end of the text. These spaces are hard to see just by looking
   at the data.

   We use the TRIM function to remove any leading or trailing spaces
   and make sure the data is clean and standardized.
   ================================================================ 
   */


-- Check for unwated spaces
SELECT cst_firstname
FROM bronze.crm_cust_info
WHERE cst_firstname <> TRIM (cst_firstname)

-- from our result we could see that we have 17 unwanted spaces in the 
-- customers first name. So we have to fix this issue.
-- Again the Expectation is NO RESULT. 
-- We will do this for all the string values we have in this tables.


-- Transformation to clean up the unwanted space.
SELECT 
    cst_id,
    cst_key,
    TRIM (cst_firstname) AS cst_firstname,
    TRIM (cst_lastname) AS cst_lastname,
    cst_marital_status
    cst_gndr,
    cst_create_date

FROM (
    SELECT *,
    ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) as flag_last
    FROM bronze.crm_cust_info
    )
    WHERE flag_last =1 

-- And with this we have cleaned up those two colums from any unwanted spaces.
