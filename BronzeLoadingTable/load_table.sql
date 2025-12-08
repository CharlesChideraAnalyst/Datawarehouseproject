
/* =========================================================================
   DATA WAREHOUSE PROJECT – BRONZE LAYER (LOAD STEP)

   In this step, we load our raw CSV files from the CRM and ERP systems
   into the Bronze tables. This is the first place where our source data
   enters the warehouse.

   At this stage, we do not change anything in the data. We simply move it
   from the files into our tables, exactly the way it came from the source.

   Important things to check before loading:
     1. Make sure the files have the correct column names (headers),
        the right separator (comma), and the right text format (UTF-8).
     2. Load the data carefully so we do not get half-loaded tables.
     3. Count the number of rows loaded so we can confirm everything
        moved correctly.
     4. After the load, run a few quick checks to make sure all the data
        is complete, no important fields are missing, and nothing is duplicated.

   This step is very important because it sets the foundation for the
   cleaning and transformation work we will do later in the Silver layer.
   ========================================================================= */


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




/* =========================================================================
   HANDLING ERRORS DURING DATA LOAD (BRONZE LAYER)

   Sometimes, when we try to load our source data into the database using
   VS Code, we may see an error. This is normal, so do not be worried.
   Most of the time, the issue is not with our data, but with how VS Code
   handles the loading command.

   If this happens, here is the simple solution:

     1. Open pgAdmin.
     2. Go to the "Object Explorer" on the left side.
     3. Right-click on the database you are working on.
     4. Select "PSQL Tools".

   This will open a terminal window where you can safely run the load
   command again. Copy the code below and paste it in the PSQL Tools. Using PSQL directly often fixes errors because it
   supports the \copy command correctly.

   By doing this, we make sure our data loads fully and correctly into
   the right tables.
   ========================================================================= */



\copy bronze.crm_cust_info FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_cust_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy  bronze.crm_prd_info FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_prd_info.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.crm_sales_details 'C:\Users\Chidera\Datawarehouseproject\bronze.crm_sales_details.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.erp_cust_az12 FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_cust_az12.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.erp_loc_a101 FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_loc_a101.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy bronze.erp_px_cat_g1v2 FROM 'C:\Users\Chidera\Datawarehouseproject\bronze.erp_px_cat_g1v2.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');




/* =========================================================================
   CHECKING THAT ALL TABLES LOADED CORRECTLY (BRONZE LAYER)

   Now that we have loaded all our source data into the Bronze tables,
   we need to do a quick check to make sure everything loaded the right way.

   Instead of showing the whole table (which can be very large), we only
   view the first 10 rows. This helps us confirm:
     - The data is in the correct table
     - The columns are correct
     - The rows loaded successfully
     - No wrong or empty values at the top

   This is a simple but important step to ensure the load process worked
   as expected.
   ========================================================================= 
   */


SELECT *
FROM bronze.crm_cust_info
limit 10


SELECT *
FROM bronze.crm_prd_info
LIMIT 10


SELECT *
FROM bronze.crm_sales_details
limit 10


SELECT *
FROM bronze.erp_cust_az12
limit 10



SELECT *
FROM bronze.erp_loc_a101
limit 10

SELECT *
FROM bronze.erp_px_cat_g1v2
limit 10