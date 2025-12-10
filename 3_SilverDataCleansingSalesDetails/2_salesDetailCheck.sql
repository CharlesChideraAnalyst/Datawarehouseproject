/* ================================================================
   SALES DETAILS – CHECKING QUANTITY AND PRICE QUALITY

   Before we clean and load the Sales Details data, we need to check
   the quantity and price columns. These values directly affect the
   Sales calculation:
        Sales = quantity * price

   Business Rules:
     • No negative values are allowed
     • Quantity and price cannot be zero
     • Quantity and price cannot be NULL

   In this step, we will check all rows to make sure they follow
   these rules. Any value that breaks the rules must be fixed  before loading into the Silver layer.
   ================================================================ 
*/
-- Sales = Quantity * Price
-- Value must not be NULL, Zero, or Negative.

SELECT DISTINCT
sls_sales,
sls_quantity,
sls_price
FROM bronze.crm_sales_details
WHERE sls_sales <> sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <=0 OR sls_quantity <=0 OR sls_price <= 0
ORDER BY
sls_sales,
sls_quantity,
sls_price

-- From our analysis, we identified bad data in the sales table.
-- There are NULL, zero, and negative values in the sales quantity and price columns.
-- We also found incorrect or inconsistent sales calculations.
-- These issues must be cleaned before loading into the Silver layer.


-- Best Practice:
-- 1. Do not transform everything on your own. First speak with someone from the business or the source team.
--    Show them examples of the bad data and agree on how the issues should be fixed.
--
-- 2. Two possible solutions:
--    a. The source system team fixes the issue directly in their system.
--    b. The data warehouse team applies fixes using agreed business rules.
--
-- Rules to Fix Errors:
-- 1. If sales is negative, zero, or NULL, derive it using (quantity * price).
-- 2. If price is zero or NULL, calculate it using (sales / quantity).
-- 3. If price is negative, convert it to a positive value.
--
-- We will now build the transformation based on these rules.



SELECT DISTINCT
sls_sales AS old_sls_sales,
sls_quantity,
sls_price AS old_sls_price,

CASE 
    WHEN sls_sales IS NULL OR sls_sales <=0 OR sls_sales <> sls_quantity *ABS(sls_price)
    THEN sls_quantity * ABS(sls_price)
    ELSE sls_sales
END AS sls_sales,

CASE 
    WHEN sls_price IS NULL or sls_price <=0
    THEN sls_sales / COALESCE(sls_quantity, 0)
    ELSE sls_price 
END AS sls_price

FROM bronze.crm_sales_details
WHERE sls_sales <> sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales <=0 OR sls_quantity <=0 OR sls_price <= 0
ORDER BY
sls_sales,
sls_quantity,
sls_price

-- Now this is better because we are presenting now better data for analyzes and reporting.

SELECT 
sls_ord_num,
sls_prd_key,
sls_cust_id,
CASE
    WHEN sls_order_dt = 0 OR LENGTH(sls_order_dt::TEXT) <> 8 THEN NULL
    ELSE TO_DATE(sls_order_dt::TEXT, 'YYYYMMDD')
END AS sls_order_dt,


CASE
    WHEN sls_ship_dt = 0 OR LENGTH(sls_ship_dt::TEXT) <> 8 THEN NULL
    ELSE TO_DATE(sls_ship_dt::TEXT, 'YYYYMMDD')
END AS sls_ship_dt,


CASE
    WHEN sls_due_dt = 0 OR LENGTH(sls_due_dt::TEXT) <> 8 THEN NULL
    ELSE TO_DATE(sls_due_dt::TEXT, 'YYYYMMDD')
END AS sls_due_dt,

CASE 
    WHEN sls_sales IS NULL OR sls_sales <=0 OR sls_sales <> sls_quantity *ABS(sls_price)
    THEN sls_quantity * ABS(sls_price)
    ELSE sls_sales
END AS sls_sales,

sls_quantity,

CASE 
    WHEN sls_price IS NULL or sls_price <=0
    THEN sls_sales / COALESCE(sls_quantity, 0)
    ELSE sls_price 
END AS sls_price
FROM bronze.crm_sales_details 