/* ================================================================
   STANDARDIZING PRODUCT LINE VALUES (REPLACING ABBREVIATIONS)

   In the Product Info table, the product_line column contains
   short abbreviations. Since we are building a clean Data Warehouse,
   we want to replace these abbreviations with full, clear names.

   To do this correctly, we will confirm the meaning of each
   abbreviation with the experts who manage the source system.
   After we have the correct full names, we will update the data
   so the product line values are complete and easy to understand.
   ================================================================ */



-- REPLACING ABBREVIATIONS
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
prd_start_dt,
prd_end_dt
FROM bronze.crm_prd_info

-- Now we have replace the short values to a full name for better performance.