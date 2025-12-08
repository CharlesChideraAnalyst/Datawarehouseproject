/*
            DATA WAREHOUSE PROJECT – BRONZE LAYER (EXTRACT PHASE)
            =====================================================

The Extract (E) step focuses on selecting and pulling raw data
from the source systems into the Bronze layer. At this stage,
no transformations or business rules are applied. The goal is
to identify the required datasets and load them exactly as they exist in the source — a strict one-to-one copy.


--  This step forms the foundation of the ETL pipeline and prepares the raw data for 
further cleaning and transformation in the  Silver and Gold layers.

Source Tables Included: customer_information, product_information, sales_details,  customer_birthday_gender, 
customer country and product_category.
All tables in this Bronze layer represent untouched, source-level datasets and support full-load extraction strategies.
*/



-- 1. Create schema 
CREATE SCHEMA bronze;

-- 1.   crm_cust_info

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             VARCHAR(50),
    cst_firstname       VARCHAR(50),
    cst_lastname        VARCHAR(50),
    cst_marital_status  VARCHAR(50),
    cst_gndr            VARCHAR(50),
    cst_create_date     DATE
);


--2.     crm_prd_info

CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      VARCHAR(50),
    prd_nm       VARCHAR(50),
    prd_cost     INT,
    prd_line     VARCHAR(50),
    prd_start_dt TIMESTAMP,
    prd_end_dt   TIMESTAMP
);


--3.     crm_sales_details

CREATE TABLE bronze.crm_sales_details (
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


--4.    erp_loc_a101

CREATE TABLE bronze.erp_loc_a101 (
    cid    VARCHAR(50),
    cntry  VARCHAR(50)
);


--5.    erp_cust_az12

CREATE TABLE bronze.erp_cust_az12 (
    cid    VARCHAR(50),
    bdate  DATE,
    gen    VARCHAR(50)
);


--6.     erp_px_cat_g1v2

CREATE TABLE bronze.erp_px_cat_g1v2 (
    id           VARCHAR(50),
    cat          VARCHAR(50),
    subcat       VARCHAR(50),
    maintenance  VARCHAR(50)
);
