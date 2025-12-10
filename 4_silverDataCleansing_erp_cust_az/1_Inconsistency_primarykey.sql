/* 
Silver Data Cleansing: customer_az12

This table has three columns: Cid, Birthdate, and Gender.
From our data model, we must connect this table to the CRM customer_info table
using the Cid column (customer key). So the Cid values must match correctly.

Problem:
Some Cid values have extra letters added to them (for example “NAS”).
Because of this, the Cid will not match with the customer_info table.
There is no business reason to keep these extra letters, and it looks like
they are from old data.

Solution:
We will clean the Cid column and remove these extra characters so the IDs
can match properly and the tables can connect without issues.
*/

SELECT

CASE 
    WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LENGTH(cid) - 3)
    ELSE cid
END AS cid,

bdate,
gen
FROM bronze.erp_cust_az12

-- With this we now have a nice ID to be join with other table.