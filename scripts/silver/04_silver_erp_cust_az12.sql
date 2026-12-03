TRUNCATE TABLE silver.erp_cust_az12;
INSERT INTO silver.erp_cust_az12(
cid,
bdate,
gen)
SELECT 
CASE WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid, 4 , LENGTH(cid))
	ELSE cid
END AS cid,
CASE WHEN bdate > current_date() THEN NULL 
	ELSE bdate
    END AS bdate,
CASE WHEN UPPER(TRIM(gen))	IN ('F' , 'FEMALE') THEN 'Female'
	WHEN UPPER(TRIM(gen))	IN ('M' , 'MALE') THEN 'Male'
	ELSE 'n/a'
    END AS gen
FROM bronze.erp_cust_az12;


## ----------------------------------------------------------------------

SELECT * FROM silver.erp_cust_az12;

-- Identify Out-of-Range Dates
-- Expectation: Birthdates between 1924-01-01 and Today
SELECT DISTINCT
    bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01'
   OR bdate > CURRENT_DATE();

-- Data Standardization & Consistency
SELECT DISTINCT
    gen
FROM silver.erp_cust_az12;


