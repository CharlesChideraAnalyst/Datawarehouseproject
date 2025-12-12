/* ============================================================================
   GOLD LAYER – PRODUCT INFORMATION

   Here we are building the product information for the gold layer.

   The product details exist in both CRM and ERP sources. 
   We will start with the cleaned CRM product table, and then
   join it with the ERP product table to add any missing details.

   We use a LEFT JOIN because we want to keep all CRM products,
   even if they do not exist in the ERP table.

   The aim is to create one final, trusted product table that is 
   ready for reporting and business analysis.
=========================================================================== 
*/

SELECT 
pn.prd_id,
pn.cat_id,
pn.prd_key,
pn.prd_nm,
pn.prd_cost,
pn.prd_line,
pn.prd_start_dt,
pc.cat,
pc.subcat,
pc.maintenance
FROM silver.crm_prd_info AS pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
ON pn.cat_id = pc.id
WHERE prd_end_dt IS NULL -- Filtering our all histrical date

-- Now to make sure that our product keys is unique because we will be 
-- using it to join the sales tables.

SELECT prd_key, COUNT (*) FROM (

    SELECT 
    pn.prd_id,
    pn.cat_id,
    pn.prd_key,
    pn.prd_nm,
    pn.prd_cost,
    pn.prd_line,
    pn.prd_start_dt,
    pc.cat,
    pc.subcat,
    pc.maintenance
    FROM silver.crm_prd_info AS pn
    LEFT JOIN silver.erp_px_cat_g1v2 pc
    ON pn.cat_id = pc.id
    WHERE prd_end_dt IS NULL -- Filtering our all histrical date

)
GROUP BY prd_key
HAVING COUNT (*) >1
-- Nice we dont have any duplicate and the second table we joined 
-- didnt cause any duplicate