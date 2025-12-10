/* ================================================================
   SILVER LAYER – INSERT CLEAN PRODUCT DATA

   Now that we have transformed and cleaned the sales detail table,
   we will insert the results into the new Silver table.

   Notes:
     • Always make sure your Silver table DDL matches the data you
       are inserting. Update the table structure if needed before
       inserting new data.
     • This insertion is part of the Silver layer process, ensuring
       that all product data is clean, standardized, and ready for
       the Gold layer.

   This step finalizes the Silver layer for sales details.
   ================================================================ 
   */

INSERT INTO silver.crm_sales_details (
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
)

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

-- Now lets check to make sure everything is properly loaded and colums are matching and working perfectly.

SELECT *
FROM silver.crm_sales_details