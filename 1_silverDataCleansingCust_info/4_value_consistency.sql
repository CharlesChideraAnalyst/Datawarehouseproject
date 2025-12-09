/* ================================================================
   SILVER LAYER – DATA QUALITY CHECK
   STANDARDIZE MARITAL STATUS AND GENDER

   The columns "marital_status" and "gender" have low cardinality,
   meaning they only contain a few possible values.

   To make the data consistent we will just do the following:
     • Replace abbreviations in the gender column:
         - 'M' → 'Male'
         - 'F' → 'Female'
     • Replace any NULL or missing values with a default value, e.g., 'N/A'
     • Use the UPPER function to make all text capital letters
     • Use TRIM to remove any extra spaces at the start or end

   This ensures the data is clean, consistent, and standardized.
   ================================================================ */

   SELECT 
    cst_id,
    cst_key,
    TRIM (cst_firstname) AS cst_firstname,
    TRIM (cst_lastname) AS cst_lastname,
    cst_marital_status,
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

-- Now we can do the same for the marital stauts 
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

-- Now as you can see now we have a full values for the gender and marital status 
-- as well as handling the NULL values in our data.


