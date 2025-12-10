/* 
   Now let's look at the next column: the customer's birthdate.

   • First, we check if the value is actually stored as a real DATE.
   • Second, we check if the birthdate is too old to be realistic, 
     for example something like '1924-01-01'.

   • We also need to check the other side — a customer cannot have 
     a birthdate in the future. So we compare the date with the current date (GETDATE).

   These checks help us keep only valid and believable birthdates in the silver layer.
*/


-- Identify Out-of-Range Dates.

SELECT DISTINCT
bdate
FROM bronze.erp_cust_az12
WHERE bdate < '1924-01-01'
OR bdate > CURRENT_DATE;

/*
From our results, we have see that some birthdate values are invalid.
The most unrealistic issue is that some customers have birthdates in the future,
which is not acceptable.

In this case, we should report the issue to the source system so they can fix it.
If that is not possible, we can either leave them as bad data or replace the
extreme/incorrect dates with NULL to avoid wrong calculations.
*/


SELECT

CASE 
    WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4, LENGTH(cid) - 3)
    ELSE cid
END AS cid,

CASE 
    WHEN bdate > CURRENT_DATE THEN NULL
    ELSE bdate
END AS bdate,
gen
FROM bronze.erp_cust_az12


-- Now we have replace customers that have birthday in the future with NULL.

