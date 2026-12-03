-- CLEAN & LOAD crm_prd_info
SELECT * FROM bronze.crm_prd_info;

-- EXTRACTS cat_id from prd_key AND REPLACE - TO _
-- EXTRACTS prd_key from prd_key after cat_id
-- CHANGE THE NULL VALUE FROM prd_cost COZ cost nerver be null it is zero or something value
SELECT 
prd_id,
prd_key,
REPLACE(SUBSTRING(prd_key,1,5 ), '-','_' )AS cat_id,
SUBSTRING(prd_key,7, LENGTH(prd_key)) AS prd_key,
prd_nm,
IFNULL(prd_cost, 0)AS prd_cost,
prd_line,
prd_start_dt,
prd_end_dt 
FROM bronze.crm_prd_info;

-- CHECK DATA STANDARDIZATION & CONSISTENCY
SELECT 
prd_id,
prd_key,
REPLACE(SUBSTRING(prd_key,1,5 ), '-','_' )AS cat_id,
SUBSTRING(prd_key,7, LENGTH(prd_key)) AS prd_key,
prd_nm,
IFNULL(prd_cost, 0)AS prd_cost,
CASE UPPER(TRIM(prd_line)) 
	WHEN'M' THEN 'Mountain'
	WHEN 'R' THEN 'Road'
    WHEN 'S' THEN 'Other Sales'
    WHEN 'T' THEN 'Touring'
    ELSE 'N/A'
END AS prd_line,
prd_start_dt,
prd_end_dt 
FROM bronze.crm_prd_info;

-- CHECK DATE START DATE IS ALWAYS OLDER THEN START DATE
select * from bronze.crm_prd_info
where prd_end_dt < prd_start_dt;

-- FIX DATE PROBLEM WITH THE HELP OF LEAD FN IN WINDOW FN
-- REMOVE TIME WITH THE HELP OF CAST (AS DATE) 

SELECT 
prd_id,
REPLACE(SUBSTRING(prd_key,1,5 ), '-','_' )AS cat_id,
SUBSTRING(prd_key,7, LENGTH(prd_key)) AS prd_key,
prd_nm,
IFNULL(prd_cost, 0)AS prd_cost,
CASE UPPER(TRIM(prd_line)) 
	WHEN'M' THEN 'Mountain'
	WHEN'R' THEN 'Road'
    WHEN'S' THEN 'Other Sales'
    WHEN'T' THEN 'Touring'
    ELSE'N/A'
END AS prd_line,
CAST(prd_start_dt AS DATE) AS prd_start_dt,
CAST(LEAD (prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt) - INTERVAL 1 DAY AS DATE) AS prd_end_dt 
FROM bronze.crm_prd_info;

-- LOAD THE DATA INTO silver.crm_prd_info
TRUNCATE TABLE 	silver.crm_prd_info;
INSERT INTO silver.crm_prd_info (
	prd_id,
    cat_id,
    prd_key,
    prd_nm,
    prd_cost,
    prd_line,
    prd_start_dt,
    prd_end_dt
)
SELECT 
prd_id,
REPLACE(SUBSTRING(prd_key,1,5 ), '-','_' )AS cat_id, -- EXTRACT CATEGORY ID
SUBSTRING(prd_key,7, LENGTH(prd_key)) AS prd_key, -- EXTRACT PRODUCT KEY
prd_nm,
IFNULL(prd_cost, 0)AS prd_cost,
CASE UPPER(TRIM(prd_line)) 
	WHEN'M' THEN 'Mountain'
	WHEN'R' THEN 'Road'
    WHEN'S' THEN 'Other Sales'
    WHEN'T' THEN 'Touring'
    ELSE'N/A'
END AS prd_line, -- REPLACE THE VALUE TO DESCRIPTIVE VALUES
CAST(prd_start_dt AS DATE) AS prd_start_dt,
CAST(
	LEAD (prd_start_dt) OVER (PARTITION BY prd_key ORDER BY prd_start_dt) - INTERVAL 1 DAY AS DATE) 
	AS prd_end_dt -- CALCULATE END DATE AS ONE DAY BEFORE THE NEXT START DATE
FROM bronze.crm_prd_info;



## -------------------------------------------------------------------------
SELECT * FROM silver.crm_prd_info;



-- TESTING AFTER LOAD CLEAN DATA INTO TABLE
-- Check for NULLs or Duplicates in Primary Key
-- Expectation: No Results
SELECT
    prd_id,
    COUNT(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

-- Check for Unwanted Spaces
-- Expectation: No Results
SELECT
    prd_nm
FROM silver.crm_prd_info
WHERE prd_nm != TRIM(prd_nm);

-- Check for NULLs or Negative Values in Cost
-- Expectation: No Results
SELECT
    prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;

-- Data Standardization & Consistency
SELECT DISTINCT
    prd_line
FROM silver.crm_prd_info;

-- Check for Invalid Date Orders (Start Date > End Date)
-- Expectation: No Results
SELECT
    *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;





