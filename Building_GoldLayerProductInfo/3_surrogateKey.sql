/* ============================================================================
   DIMENSION OR FACT?

   In this table, all the columns are describing the product. 
   We do not have any transactions, quantities, or measures.
   Each row represents one product and contains only descriptive details.

   This means the table is a DIMENSION table.

   For this dimension, we will create a surrogate key inside the 
   data warehouse. A surrogate key is a system-generated unique number 
   that helps us keep the records unique and connect the data model 
   properly.

   We will generate this surrogate key using the ROW_NUMBER() function.
=========================================================================== */
SELECT 
ROW_NUMBER() OVER (ORDER BY pn.prd_start_dt, pn.prd_key) AS product_key,
pn.prd_id AS product_id,
pn.prd_key AS product_number,
pn.prd_nm  AS product_name,
pn.cat_id AS category_id,
pc.cat AS category,
pc.subcat AS subcategory,
pc.maintenance AS maintenance,
pn.prd_cost AS cost,
pn.prd_line AS productline,
pn.prd_start_dt AS start_date

FROM silver.crm_prd_info AS pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
ON pn.cat_id = pc.id
WHERE prd_end_dt IS NULL -- Filtering our all histrical date

-- we have generate a primary key for each product and we will be using it to connect our data model.
