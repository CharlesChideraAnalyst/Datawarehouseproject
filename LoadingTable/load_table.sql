/*
sdsjhdsajdisjdsdsjdsdosa
djsadsdsaldsajdsdskdsa
skdksaldsdsds
*/

COPY bronze.crm_cust_info
FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_cust_info.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY bronze.crm_prd_info
FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_prd_info.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY bronze.crm_sales_details
FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_sales_details.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY bronze.erp_cust_az12
FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_cust_az12.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY bronze.erp_loc_a101
FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_loc_a101.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY bronze.erp_px_cat_g1v2
FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_px_cat_g1v2.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');




------------------


\copy bronze.crm_cust_info FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_cust_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy  bronze.crm_prd_info FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_prd_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.crm_sales_details 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_sales_details.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.erp_cust_az12 FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_cust_az12.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.erp_loc_a101 FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_loc_a101.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.erp_px_cat_g1v2 FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_px_cat_g1v2.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');



SELECT *
FROM bronze.crm_cust_info
limit 10


SELECT *
FROM bronze.crm_prd_info
LIMIT 10


SELECT *
FROM bronze.crm_sales_details
limit 5


SELECT *
FROM bronze.erp_cust_az12
limit 5



SELECT *
FROM bronze.erp_loc_a101
limit 5

SELECT *
FROM bronze.erp_px_cat_g1v2
limit 5