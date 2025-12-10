/*
Now we will check each column for data standardization and consistency.
This means making sure the values follow the same format, spelling, and style
so the data is clean and uniform across the whole table.
*/

SELECT DISTINCT
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2
-- Everything is fine here, no Null.
-- This table has a good data quality and we dont have to clean up anything

-- However we have to follow our process and load it from the bronze to silver
-- even if we didnt trasnform anything. 