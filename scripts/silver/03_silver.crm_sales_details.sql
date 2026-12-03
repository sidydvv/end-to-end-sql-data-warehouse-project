-- CHANGE THE VALUES INTO IN MEANINGFUL DATES
-- IMPROVING THE QUALITY OF SALES,QUANTITY,PRICE
-- LOAD THE DATA 
TRUNCATE TABLE silver.crm_sales_details;
INSERT INTO silver.crm_sales_details (
	sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    sls_order_dt,
    sls_ship_dt,
    sls_due_dt,
    sls_sales,
    sls_quantity,
    sls_price
    )
SELECT
sls_ord_num,
sls_prd_key,
sls_cust_id,
    CASE WHEN sls_order_dt = 0 OR length(sls_order_dt) != 8 THEN NULL 
    ELSE STR_TO_DATE(sls_order_dt, '%Y%m%d')
    END AS sls_order_dt,
    CASE WHEN sls_ship_dt = 0 OR length(sls_ship_dt) != 8 THEN NULL
    ELSE STR_TO_DATE(sls_ship_dt, '%Y%m%d')
    END AS sls_ship_dt,
    CASE WHEN sls_due_dt = 0 OR length(sls_due_dt) != 8 THEN NULL
    ELSE STR_TO_DATE(sls_due_dt, '%Y%m%d')
    END AS sls_due_dt,
    CASE 
        WHEN (sls_sales IS NULL OR sls_sales <= 0 OR sls_sales != sls_quantity * ABS(sls_price))
             AND sls_price IS NOT NULL AND sls_price != 0
            THEN sls_quantity * ABS(sls_price)
        ELSE sls_sales
    END AS sls_sales,
    sls_quantity,
    CASE 
        WHEN sls_price IS NULL OR sls_price <= 0
            THEN ROUND(sls_sales / NULLIF(sls_quantity, 0), 0)
        ELSE sls_price
    END AS sls_price
FROM bronze.crm_sales_details;

## ----------------------------------------------------------

SELECT * FROM silver.crm_sales_details;

-- Check for Invalid Date Orders (Order Date > Shipping/Due Dates)
-- Expectation: No Results
SELECT
    *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
   OR sls_order_dt > sls_due_dt;

-- Check Data Consistency: Sales = Quantity * Price
-- Expectation: No Results
SELECT DISTINCT
    sls_sales,
    sls_quantity,
    sls_price
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
   OR sls_sales IS NULL
   OR sls_quantity IS NULL
   OR sls_price IS NULL
   OR sls_sales <= 0
   OR sls_quantity <= 0
   OR sls_price <= 0
ORDER BY sls_sales, sls_quantity, sls_price;


