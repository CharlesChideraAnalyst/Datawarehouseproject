/* ================================================================
   SILVER LAYER – INSERT CLEAN DATA

   Now that we have cleaned and standardized the customer information,
   we will load it into the Silver table.

   Steps:
     • Use INSERT INTO to load only the specified columns
     • Make sure we insert only the cleaned and transformed data
     • After inserting, we will run all the data quality checks
       we used earlier to verify the Silver table is correct and complete

   This ensures that our Silver table has high-quality, consistent data
   ready for the Gold layer.
   ================================================================ */

INSERT INTO silver.crm_cust_info (
    cst_id,
    cst_key,
    cst_firstname,
    cst_lastname,
    cst_marital_status,
    cst_gndr,
    cst_create_date
)

    SELECT 
    cst_id,
    cst_key,
    TRIM (cst_firstname) AS cst_firstname,
    TRIM (cst_lastname) AS cst_lastname,
    CASE 
        WHEN UPPER (TRIM (cst_marital_status)) = 'S' THEN 'Single'
        WHEN UPPER (TRIM (cst_marital_status)) = 'M' THEN 'Married'
        ELSE 'n/a'
    END AS cst_marital_status,
    
    CASE 
        WHEN UPPER (TRIM (cst_gndr)) = 'F' THEN 'Female'
        WHEN UPPER (TRIM (cst_gndr)) = 'M' THEN 'Male'
        ELSE 'n/a'
    END AS cst_gndr,
    cst_create_date

FROM (
    SELECT *,
    ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) as flag_last
    FROM bronze.crm_cust_info
    )
    WHERE flag_last =1 


/* ================================================================
   SILVER LAYER – QUALITY CHECK

   Now that we have inserted the clean and standardized data into the
   Silver tables, we need to check the quality of the data.

   Steps:
     • Re-run all the data quality queries we used during cleaning
       (e.g., check for NULLs, duplicates, unwanted spaces, and standardization)
     • The expected result for all checks should be NO rows returned
       (meaning all data is clean and correct)

   Note:
     • Low cardinality columns (like gender or marital_status) should
       contain only the values we defined during cleaning and standardization
       (e.g., 'Male', 'Female', 'N/A').

   This ensures the Silver tables are fully ready for the Gold layer.
   ================================================================ */


-- Now lets take a look at our silver customer info to see the clean data.

SELECT *
FROM silver.crm_cust_info