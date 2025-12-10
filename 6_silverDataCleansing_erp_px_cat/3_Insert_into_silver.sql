/*
Even though we did not apply any transformations here,
we still need to follow our process and load the data
from the Bronze layer into the Silver layer.
This keeps our pipeline consistent and complete.
*/

INSERT INTO silver.erp_px_cat_g1v2(

    id,
    cat,
    subcat,
    maintenance
)

SELECT 
id,
cat,
subcat,
maintenance
FROM bronze.erp_px_cat_g1v2

-- Now everything is inserted and working perfectly fine.
SELECT *
FROM silver.erp_px_cat_g1v2