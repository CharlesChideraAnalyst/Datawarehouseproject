/* ================================================================
   DATA CLEANING – FIXING DUPLICATE RECORDS

   Some IDs appear more than once in the table. To clean this,
   we keep only the latest record based on the creation date.

   Steps:
     • Rank the records for each ID by creation date
     • The newest record gets the highest rank
     • Keep only the top (latest) record and remove the rest

   This ensures every ID appears only once in the cleaned data.
   ================================================================ */


SELECT *,
ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) as flag_last
FROM bronze.crm_cust_info
WHERE cst_id = 29466


/* ================================================================
   USING THE RANKING RESULT

   After ranking the records by creation date, we only need the
   newest one for each ID. The newest record is always the one
   with Rank = 1.

   So we will filter the data and keep only rows where the rank
   is equal to 1. This gives us the correct and most recent record
   for every ID.
   ================================================================ */


SELECT *
FROM (
    SELECT *,
    ROW_NUMBER() OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) as flag_last
    FROM bronze.crm_cust_info
 )
 WHERE flag_last =1 

/*

   With this step, we have created a transformation that removes
   all duplicate primary key records. By keeping only the newest
   record (Rank = 1), we make sure every ID appears once and the
   data is clean and correct.
 */
