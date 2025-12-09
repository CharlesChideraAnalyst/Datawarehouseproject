/* ================================================================
   CHECKING FOR NULLS OR NEGATIVE NUMBERS

   In this step, we want to make sure that our Product Info table
   does not contain any missing values (NULLs) or negative numbers
   in the cost column.

   A negative product cost is not realistic for any business, so we
   must confirm that all costs are positive and valid. If we find
   any NULL or negative values, it means the data needs to be fixed.
   ================================================================ 
*/


-- Check for NULLs or Negative Numbers in the Product Cost.

SELECT prd_cost
FROM bronze.crm_prd_info
WHERE prd_cost <0 or prd_cost is NULL
-- From the result we don’t have any negative values but we have Nulls
-- So we will handle this by replacing the NULLs values with a Zero(0)
-- Using the COALESCE.


SELECT
prd_id,
REPLACE (SUBSTRING (prd_key, 1, 5), '-', '_') AS cat_id,
SUBSTRING (prd_key, 7, LENGTH (prd_key)) AS prd_key,
prd_nm,
COALESCE(prd_cost, 0) AS prd_cost,
prd_line,
prd_start_dt,
prd_end_dt
FROM bronze.crm_prd_info
-- Here we have replace our Null values with 0 
-- this is better for our calculation especially during the aggregate function.