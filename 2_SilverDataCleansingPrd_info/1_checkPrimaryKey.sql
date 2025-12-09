/* ================================================================
   SILVER LAYER – CLEANING PRODUCT INFORMATION

   This is the second table we are cleaning and loading into the
   Silver layer. Before we make any changes, we must first check
   if the data has problems.

   Our first check is the primary key (product_id):
     • Make sure product_id is not empty (no NULL values).
     • Make sure product_id is not repeated (no duplicates).

   The result we want is: NO rows returned.
   If we see any rows, it means we have issues in the data that 
   we must fix before moving on.
   ================================================================ 
   */

-- Check for Nulls or Duplicates in Primary Key

SELECT
prd_id,
COUNT (*)
FROM bronze.crm_prd_info
GROUP BY prd_id
HAVING COUNT (*) >1 OR prd_id IS NULL

--No Result: This means everything is safe and we dont have any Nulls or duplicate in the Primary Key


