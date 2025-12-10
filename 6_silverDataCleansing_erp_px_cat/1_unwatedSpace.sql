/*
This is the last table, so we need to check its data quality and find all errors.

From our data model, the Id in this table connects directly to the product info table,
so the Id is already correct and ready to use.

Next, we will check the string columns to see if they contain any unwanted spaces
at the beginning or end, and clean them where necessary.
*/

SELECT 
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2


-- Check for unwated spaces
SELECT * 
FROM bronze.erp_px_cat_g1v2
WHERE cat <> TRIM(cat) OR subcat <> TRIM (subcat) OR maintenance <> TRIM(maintenance)
-- Result: Everything is fine, no unwanted spaces in the three colums

