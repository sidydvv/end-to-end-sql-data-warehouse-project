TRUNCATE TABLE silver.erp_px_cat_g1v2;
INSERT INTO silver.erp_px_cat_g1v2(
id,
cat,
subcat,
maintenace
)
SELECT 
id, 
cat, 
subcat, 
maintenace
FROM bronze.erp_px_cat_g1v2;


## ---------------------------------------------------------------

SELECT * FROM silver.erp_px_cat_g1v2;

-- Check for Unwanted Spaces
-- Expectation: No Results
SELECT
    *
FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat)
   OR subcat != TRIM(subcat)
   OR maintenance != TRIM(maintenance);

-- Data Standardization & Consistency
SELECT DISTINCT
    maintenance
FROM silver.erp_px_cat_g1v2;

