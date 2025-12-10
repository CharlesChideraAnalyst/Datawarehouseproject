/* ================================================================
   SILVER LAYER – CLEAN AND LOAD SALES DETAILS

   This is the last table from our CRM data that we will process
   into the Silver layer. 

   First, we will check the date columns in the table. Some of these
   dates are stored as integers, not proper dates. We need to convert
   them into real date values.

   Steps to ensure quality before conversion:
     1. Check for negative values – these are invalid and need attention.
     2. Replace zeros with NULL – zero is not a valid date.

   After cleaning the integer dates, we can safely convert them to
   proper date format and load the cleaned data into the Silver table.
   ================================================================ 
*/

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

sls_sales,
sls_quantity
FROM bronze.crm_sales_details 
-- Now we have good date format and there are no wrong data inside.
-- we lastly have to make sure that our order date is higher than our shipping and due date.


SELECT *
FROM bronze.crm_sales_details
WHERE sls_order_dt > sls_ship_dt 
OR sls_order_dt > sls_due_dt
-- Result is really good and everything is safe