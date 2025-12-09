/* ================================================================
   SILVER LAYER – INSERT CLEAN PRODUCT DATA

   Now that we have transformed and cleaned the Product Info data,
   we will insert the results into the new Silver table.

   Notes:
     • Always make sure your Silver table DDL matches the data you
       are inserting. Update the table structure if needed before
       inserting new data.
     • This insertion is part of the Silver layer process, ensuring
       that all product data is clean, standardized, and ready for
       the Gold layer.

   This step finalizes the Silver layer for Product Info.
   ================================================================ 
   */
INSERT INTO silver.crm_prd_info(
prd_id,
cat_id,
prd_key,
prd_nm,
prd_cost,
prd_line,
prd_start_dt,
prd_end_dt
)
SELECT
prd_id,
REPLACE (SUBSTRING (prd_key, 1, 5), '-', '_') AS cat_id,
SUBSTRING (prd_key, 7, LENGTH (prd_key)) AS prd_key,
prd_nm,
COALESCE(prd_cost, 0) AS prd_cost,
CASE
    WHEN UPPER (TRIM(prd_line)) = 'M' THEN 'Mountain'
    WHEN UPPER (TRIM(prd_line)) = 'R' THEN 'Road'
    WHEN UPPER (TRIM(prd_line)) = 'S' THEN 'Other Sales'
    WHEN UPPER (TRIM(prd_line)) = 'T' THEN 'Touring'
    ELSE 'n/a'
END prd_line,
CAST(prd_start_dt AS DATE) AS prd_start_dt,
CAST(LEAD(prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt) - INTERVAL '1 day' AS DATE) AS prd_end_dt
FROM bronze.crm_prd_info


-- Now lets check to make sure everything is safe.

SELECT *
FROM silver.crm_prd_info