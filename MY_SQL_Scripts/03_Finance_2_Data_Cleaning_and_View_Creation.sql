
/*
================================================================================
PROJECT       : LendingClub Banking Analytics
MODULE        : Finance_2 Data Cleaning and View Creation
DATABASE      : lendingclub_bankanalytics
SOURCE TABLE  : finance_2
OUTPUT VIEW   : finance_2_view
TOOL          : MySQL

OBJECTIVE:
    Create a cleaned SQL view from the raw Finance_2 dataset by standardizing
    date fields, handling missing values, formatting payment information,
    and improving data consistency.

DATASET CONTAINS:
    - Borrower credit history
    - Credit inquiries and public records
    - Revolving credit information
    - Loan repayment details
    - Interest payments and recovery information

================================================================================
*/


-- =============================================================================
-- 1. SELECT DATABASE
-- =============================================================================

USE lendingclub_bankanalytics;


-- =============================================================================
-- 2. CREATE CLEANED VIEW
-- =============================================================================

CREATE OR REPLACE VIEW finance_2_view AS

SELECT

    -- Borrower identification
    id,

    -- Credit history information
    delinq_2yrs,

    -- Convert earliest credit line into DATE format
    CASE
        WHEN UPPER(TRIM(earliest_cr_line)) IN ('', 'NA', 'N/A')
            THEN NULL
        ELSE STR_TO_DATE(
            CONCAT('01-', TRIM(earliest_cr_line)),
            '%d-%b-%y'
        )
    END AS earliest_cr_line,

    inq_last_6mths,

    -- Missing numeric values remain SQL NULL
    mths_since_last_delinq,
    mths_since_last_record,

    open_acc,
    pub_rec,
    revol_bal,

    -- Handle missing revolving utilization
    CASE
        WHEN revol_util IS NULL OR TRIM(revol_util) = ''
            THEN 'N/A'
        ELSE UPPER(TRIM(revol_util))
    END AS revol_util,

    total_acc,

    -- Standardize initial loan listing status
    UPPER(TRIM(initial_list_status)) AS initial_list_status,

    -- Outstanding principal information
    out_prncp,
    out_prncp_inv,

    -- Payment information
    ROUND(total_pymnt, 2) AS total_pymnt,
    ROUND(total_pymnt_inv, 2) AS total_pymnt_inv,
    ROUND(total_rec_prncp, 2) AS total_rec_prncp,
    ROUND(total_rec_int, 2) AS total_rec_int,
    ROUND(total_rec_late_fee, 2) AS total_rec_late_fee,

    -- Recovery information
    ROUND(recoveries, 2) AS recoveries,
    ROUND(collection_recovery_fee, 2) AS collection_recovery_fee,

    -- Convert last payment date
    CASE
        WHEN UPPER(TRIM(last_pymnt_d)) IN ('', 'NA', 'N/A')
            THEN NULL
        ELSE STR_TO_DATE(
            CONCAT('01-', TRIM(last_pymnt_d)),
            '%d-%b-%y'
        )
    END AS last_pymnt_d,

    ROUND(last_pymnt_amnt, 2) AS last_pymnt_amnt,

    -- Convert next payment date
    CASE
        WHEN UPPER(TRIM(next_pymnt_d)) IN ('', 'NA', 'N/A')
            THEN NULL
        ELSE STR_TO_DATE(
            CONCAT('01-', TRIM(next_pymnt_d)),
            '%d-%b-%y'
        )
    END AS next_pymnt_d,

    -- Convert last credit pull date
    CASE
        WHEN UPPER(TRIM(last_credit_pull_d)) IN ('', 'NA', 'N/A')
            THEN NULL
        ELSE STR_TO_DATE(
            CONCAT('01-', TRIM(last_credit_pull_d)),
            '%d-%b-%y'
        )
    END AS last_credit_pull_d

FROM finance_2;


-- =============================================================================
-- 3. VALIDATE CLEANED VIEW
-- =============================================================================

-- Check total records
SELECT COUNT(*) AS total_records
FROM finance_2_view;


-- Preview cleaned data
SELECT *
FROM finance_2_view
LIMIT 10;


-- Check view structure
DESCRIBE finance_2_view;


-- =============================================================================
-- 4. VERIFY DATA CLEANING
-- =============================================================================

-- Check distinct listing status
SELECT DISTINCT initial_list_status
FROM finance_2_view;


-- Check revolving utilization values
SELECT DISTINCT revol_util
FROM finance_2_view
LIMIT 20;


-- Check converted date fields
SELECT
    earliest_cr_line,
    last_pymnt_d,
    next_pymnt_d,
    last_credit_pull_d
FROM finance_2_view
LIMIT 10;


-- =============================================================================
-- 5. VERIFY BOTH CLEANED VIEWS
-- =============================================================================

SELECT
    'Finance_1_View' AS view_name,
    COUNT(*) AS total_records
FROM finance_1_view

UNION ALL

SELECT
    'Finance_2_View' AS view_name,
    COUNT(*) AS total_records
FROM finance_2_view;


-- =============================================================================
-- END OF FINANCE_2 DATA CLEANING
-- =============================================================================
