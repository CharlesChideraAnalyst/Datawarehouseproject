/* ================================================================
   SPLITTING PRODUCT KEY INTO TWO NEW COLUMNS

   In our Product Info table, the product_key column contains
   a long string that holds more than one piece of information.
   To make the data cleaner and easier to use, we will split this
   single string into two separate columns.

   We will do this by using the SUBSTRING function to take the
   exact parts we need. This helps us create two new columns
   that are clearer and more meaningful.
   ================================================================ 
*/

SELECT
prd_id,
REPLACE (SUBSTRING (prd_key, 1, 5), '-', '_') AS cat_id,
SUBSTRING (prd_key, 7, LENGTH (prd_key)) AS prd_key,
prd_nm,
prd_cost,
prd_line,
prd_start_dt,
prd_end_dt
FROM bronze.crm_prd_info