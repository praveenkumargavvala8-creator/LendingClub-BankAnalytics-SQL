
/*
================================================================================
PROJECT       : LendingClub Banking Analytics
MODULE        : Data Cleaning and View Creation
DATABASE      : lendingclub_bankanalytics
TABLE         : finance_1
VIEW          : finance_1_view
TOOL          : MySQL

OBJECTIVE:
    Create a cleaned SQL view from the raw finance_1 table by handling
    missing values, standardizing text fields, formatting dates,
    and improving data consistency.

================================================================================
*/


-- =============================================================================
-- 1. CREATE CLEANED VIEW
-- =============================================================================

CREATE OR REPLACE VIEW finance_1_view AS(

SELECT

    -- Unique identifiers
    id,
    member_id,

    -- Loan and funding information
    loan_amnt,
    funded_amnt,
    ROUND(funded_amnt_inv, 2) AS funded_amnt_inv,
    term,
    int_rate,
    installment,

    -- Loan risk classification
    grade,
    sub_grade,

    -- Employment information: handle missing values and standardize text
    CASE
        WHEN emp_title IS NULL OR TRIM(emp_title) = ''
            THEN 'UNKNOWN'
        ELSE UPPER(TRIM(emp_title))
    END AS emp_title,

    TRIM(emp_length) AS emp_length,

    -- Borrower information
    home_ownership,
    annual_inc,
    verification_status,

    -- Convert issue date from text to date format
    STR_TO_DATE(
        CONCAT('01-', TRIM(issue_d)),
        '%d-%b-%y'
    ) AS issue_d,

    -- Loan status
    loan_status,

    -- Standardize payment plan values
    CASE
        WHEN LOWER(TRIM(pymnt_plan)) = 'n' THEN 'NO'
        WHEN LOWER(TRIM(pymnt_plan)) = 'y' THEN 'YES'
        ELSE 'UNKNOWN'
    END AS pymnt_plan,

    -- Handle missing descriptions
    CASE
        WHEN `desc` IS NULL OR TRIM(`desc`) = ''
            THEN 'UNKNOWN'
        ELSE TRIM(`desc`)
    END AS `desc`,

    -- Standardize loan purpose
    UPPER(TRIM(purpose)) AS purpose,

    -- Handle missing loan titles
    CASE
        WHEN title IS NULL OR TRIM(title) = ''
            THEN 'UNKNOWN'
        ELSE TRIM(title)
    END AS title,

    -- Geographical information
    zip_code,
    UPPER(TRIM(addr_state)) AS addr_state,

    -- Debt-to-income ratio
    dti

FROM finance_1);


-- =============================================================================
-- 2. VALIDATE THE CLEANED VIEW
-- =============================================================================

-- Check total records in the cleaned view
SELECT COUNT(*) AS total_records
FROM finance_1_view;


-- Preview cleaned records
SELECT *
FROM finance_1_view
LIMIT 10;


-- Check the view structure
DESCRIBE finance_1_view;


-- =============================================================================
-- 3. VERIFY DATA CLEANING
-- =============================================================================

-- Check employment title values
SELECT DISTINCT emp_title
FROM finance_1_view
LIMIT 20;


-- Check standardized payment plan values
SELECT DISTINCT pymnt_plan
FROM finance_1_view;


-- Check standardized loan purposes
SELECT DISTINCT purpose
FROM finance_1_view;


-- Check converted issue dates
SELECT issue_d
FROM finance_1_view
LIMIT 10;


-- =============================================================================
-- END OF DATA CLEANING AND VIEW CREATION
-- =============================================================================
