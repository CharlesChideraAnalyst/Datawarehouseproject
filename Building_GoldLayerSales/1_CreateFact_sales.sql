/* ============================================================================
   GOLD LAYER – SALES FACT TABLE

   This table contains the sales transactions, and the data comes only 
   from the CRM source (no ERP data for sales).

   DIMENSION OR FACT?
   In this table we can see many transactions, dates, measures, and IDs. 
   It also connects to multiple dimensions such as customer and product. 
   This means it is a FACT table.

   When building the fact table, we do not use the original IDs from 
   the source system. Instead, we use the surrogate keys from the 
   dimension tables. 

   Using surrogate keys makes it easier to connect the fact table to 
   the customer and product dimensions in our data model.
=========================================================================== 
*/

SELECT
sls_ord_num,
sls_prd_key,
sls_cust_id,
sls_order_dt,
sls_ship_dt,
sls_due_dt,
sls_sales,
sls_quantity,
sls_price
FROM silver.crm_sales_details 

-- We will connect our data using the surogate keys from the Customer and Product Key
-- here we will do data lookup because we will be joing the table only to get one informatin


SELECT
sd.sls_ord_num,
pr.product_id,
cu.customer_key,
sd.sls_order_dt,
sd.sls_ship_dt,
sd.sls_due_dt,
sd.sls_sales,
sd.sls_quantity,
sd.sls_price
FROM silver.crm_sales_details sd
LEFT JOIN gold.dim_products pr
ON sd.sls_prd_key = pr.product_number
LEFT JOIN gold.dim_customer cu 
ON sd.sls_cust_id = cu.customer_id
-- This is an important step in building the fact table.
-- To put the surrogate key from the dimension into the fact
