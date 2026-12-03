-- =============================================================================
-- BRONZE LAYER: LOAD CRM & ERP TABLES
-- =============================================================================
SELECT '================================================' AS status
UNION ALL
SELECT 'Loading Bronze Layer'
UNION ALL
SELECT '================================================';
-- -----------------------------------------------------------------------------
-- 1. CRM TABLES
-- -----------------------------------------------------------------------------
TRUNCATE TABLE bronze.crm_cust_info;

LOAD DATA LOCAL INFILE 'C:/Users/Administrator/OneDrive/Desktop/SQL WAREHOUSE PROJECT/01_datasets/source_crm/cust_info.csv'
INTO TABLE bronze.crm_cust_info
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@cst_id, cst_key, cst_firstname, cst_lastname, cst_material_status, cst_gndr, @cst_create_date)
SET
    cst_id = NULLIF(TRIM(@cst_id), ''),
    cst_create_date = STR_TO_DATE(NULLIF(TRIM(@cst_create_date), ''), '%d/%m/%Y');

#SELECT * FROM bronze.crm_cust_info;
# ------------------------------------------------------------------------------------
TRUNCATE TABLE bronze.crm_prd_info;

LOAD DATA LOCAL INFILE 'C:/Users/Administrator/OneDrive/Desktop/SQL WAREHOUSE PROJECT/01_datasets/source_crm/prd_info.csv'
INTO TABLE bronze.crm_prd_info
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(prd_id, prd_key, prd_nm, @prd_cost, prd_line, @prd_start_dt, @prd_end_dt)
SET
	prd_cost = NULLIF(TRIM(@prd_cost), ''),
    prd_start_dt = NULLIF(TRIM(@prd_start_dt), ''),
    prd_end_dt = NULLIF(TRIM(@prd_end_dt), '');
    
#SELECT * FROM bronze.crm_prd_info;

#-----------------------------------------------------------------------------------------
TRUNCATE TABLE bronze.crm_sales_details;

LOAD DATA LOCAL INFILE 'C:/Users/Administrator/OneDrive/Desktop/SQL WAREHOUSE PROJECT/01_datasets/source_crm/sales_details.csv'
INTO TABLE bronze.crm_sales_details
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

#SELECT * FROM bronze.crm_sales_details;
-- -----------------------------------------------------------------------------
-- 2. ERP TABLES
-- -----------------------------------------------------------------------------
TRUNCATE TABLE bronze.erp_cust_az12;

LOAD DATA LOCAL INFILE 'C:/Users/Administrator/OneDrive/Desktop/SQL WAREHOUSE PROJECT/01_datasets/source_erp/cust_az12.csv'
INTO TABLE bronze.erp_cust_az12
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(CID,@BDATE,@GEN)
SET 
	BDATE = STR_TO_DATE(NULLIF(TRIM(@BDATE), ''), '%d/%m/%Y'),
    GEN = (NULLIF(TRIM(@GEN), ''));
    
#SELECT * FROM bronze.erp_cust_az12;
#--------------------------------------------------------------------------------------------
TRUNCATE TABLE bronze.erp_loc_a101;

LOAD DATA LOCAL INFILE 'C:/Users/Administrator/OneDrive/Desktop/SQL WAREHOUSE PROJECT/01_datasets/source_erp/loc_a101.csv'
INTO TABLE bronze.erp_loc_a101
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

#SELECT * FROM bronze.erp_loc_a101;
#--------------------------------------------------------------------------------------------
TRUNCATE TABLE bronze.erp_px_cat_g1v2;

LOAD DATA LOCAL INFILE 'C:/Users/Administrator/OneDrive/Desktop/SQL WAREHOUSE PROJECT/01_datasets/source_erp/px_cat_g1v2.csv'
INTO TABLE bronze.erp_px_cat_g1v2
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

#SELECT * FROM bronze.erp_px_cat_g1v2;
-- =============================================================================
SELECT '================================================' AS status
UNION ALL
SELECT 'Bronze Layer Load Completed (CRM + ERP)'
UNION ALL
SELECT '================================================';