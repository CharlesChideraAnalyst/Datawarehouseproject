/*
Silver Layer – Customer Location

This table has information about customer locations and has only two columns.  
We can connect this table to the customer_info table using the Cid (customer ID).  
*/

SELECT 
cid,
cntry 
FROM bronze.erp_loc_a101

/*
From the result, we can see there is a problem with the Cid column.
the Cid values contain a hyphen (-), but the customer_info table does not.

Because of this, the two tables cannot join correctly.

So we need to clean the Cid column in this column by removing the hyphen (-) to make sure both tables match.
*/


SELECT 
REPLACE (cid, '-', '') AS cid,
cntry 
FROM bronze.erp_loc_a101
