/* ================================================================
   REMOVE UNWANTED SPACES IN STRING VALUES

   Some string columns may have extra spaces at the beginning or
   end of the text. These spaces are hard to see just by looking
   at the data.

   We use the TRIM function to remove any leading or trailing spaces
   and make sure the data is clean and standardized.
   ================================================================ 
   */

SELECT prd_nm
FROM bronze.crm_prd_info
WHERE prd_nm <> TRIM (prd_nm)

-- We dont have to trim this colum is safe there are no unwanted space.