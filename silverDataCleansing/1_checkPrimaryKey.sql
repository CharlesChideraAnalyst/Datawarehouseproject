/* ================================================================
   SILVER LAYER – DATA QUALITY CHECK #1
   CHECK FOR NULLS AND DUPLICATES IN PRIMARY KEYS

   Primary keys must not be NULL and must be unique.
   We check:
     • Any record where the primary key is NULL
     • Any primary key that appears more than once

   Expected result: no rows returned.
   If we see any results, it means the data has duplicates or missing
   IDs and must be fixed before moving on.
   ================================================================ 
*/

   SELECT
   cst_id,
   COUNT (*)
   FROM bronze.crm_cust_info
   GROUP BY cst_id
   HAVING COUNT (*) >1 OR cst_id IS NULL

/* ================================================================
   RESULT CHECK

   From the output, we can see this table has issues because some
   primary key values appear more than once.

   Expected result: no rows.
   Since rows were returned, it means we have duplicates that must
   be cleaned before moving forward.
   ================================================================ 
*/
