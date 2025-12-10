
/* =========================================================================
   DATA WAREHOUSE PROJECT – SILVER LAYER SPECIFICATION

   The main goal of the Silver layer is to create clean, organized, and
   standardized data. This is where we prepare the data before moving it
   into the Gold layer for reporting and analytics.

   What we do in the Silver layer:

     • Build the Silver tables that will store the cleaned and improved data.
     • Apply many data cleaning steps such as:
     • Load method: Full Load
   Important note:
     • In the Silver layer, we are NOT building a data model yet.
       Our only focus is cleaning and standardizing the data so that
       the Gold layer will have high-quality data to work with.

   The Silver layer is a key step because it turns messy raw data
   into reliable data that can be trusted for business decisions.
   ========================================================================= 
*/


-- 1. Create schema 
CREATE SCHEMA silver;

-- 1.   crm_cust_info

CREATE TABLE silver.crm_cust_info (
    cst_id              INT,
    cst_key             VARCHAR(50),
    cst_firstname       VARCHAR(50),
    cst_lastname        VARCHAR(50),
    cst_marital_status  VARCHAR(50),
    cst_gndr            VARCHAR(50),
    cst_create_date     DATE
);


--2.     crm_prd_info

CREATE TABLE silver.crm_prd_info (
    prd_id          INT,
    cat_id          VARCHAR(50),
    prd_key         VARCHAR (50),
    prd_nm          VARCHAR(50),
    prd_cost        INT,
    prd_line        VARCHAR(50),
    prd_start_dt    TIMESTAMP,
    prd_end_dt      TIMESTAMP,
    dwh_create_date DATETIME2 DEFAULT GETDATE()
);


            /* ================================================================
            RECREATING SILVER PRODUCT INFO TABLE

            First, we drop the old version of the table so we can create
            the updated structure with the correct data types and audit column.
           
            CREATING NEW SILVER PRODUCT INFO TABLE

            This silver product info table below will store the cleaned and standardized product data.
            It includes:
                • Correct data types and transfrom colums
                • A proper date range (start and end dates)
                • A timestamp column that records when the record was created
            ================================================================ */

                DROP TABLE IF EXISTS silver.crm_prd_info;
                CREATE TABLE silver.crm_prd_info (
                prd_id          INT,
                cat_id          VARCHAR(50),
                prd_key         VARCHAR(50),
                prd_nm          VARCHAR(50),
                prd_cost        NUMERIC(10,2),
                prd_line        VARCHAR(50),
                prd_start_dt    DATE,
                prd_end_dt      DATE,
                dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                );




--3.     crm_sales_details

CREATE TABLE silver.crm_sales_details (
    sls_ord_num  VARCHAR(50),
    sls_prd_key  VARCHAR(50),
    sls_cust_id  INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);



            /* ================================================================
            RECREATING SILVER PRODUCT INFO TABLE

            First, we drop the old version of the table so we can create
            the updated structure with the correct data types and audit column.
           
            CREATING NEW SILVER PRODUCT INFO TABLE

            This silver product info table below will store the cleaned and standardized product data.
            It includes:
                • Correct data types and transfrom colums
                • A proper date range (start and end dates)
                • A timestamp column that records when the record was created
            ================================================================ */

             DROP TABLE IF EXISTS silver.crm_sales_details;
            CREATE TABLE silver.crm_sales_details (
            sls_ord_num  VARCHAR(50),
            sls_prd_key  VARCHAR(50),
            sls_cust_id  INT,
            sls_order_dt DATE,
            sls_ship_dt  DATE,
            sls_due_dt   DATE,
            sls_sales    INT,
            sls_quantity INT,
            sls_price    INT,
            dwh_create_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


--4.    erp_loc_a101

CREATE TABLE silver.erp_loc_a101 (
    cid    VARCHAR(50),
    cntry  VARCHAR(50)
);


--5.    erp_cust_az12

CREATE TABLE silver.erp_cust_az12 (
    cid    VARCHAR(50),
    bdate  DATE,
    gen    VARCHAR(50)
);


--6.     erp_px_cat_g1v2

CREATE TABLE silver.erp_px_cat_g1v2 (
    id           VARCHAR(50),
    cat          VARCHAR(50),
    subcat       VARCHAR(50),
    maintenance  VARCHAR(50)
);
