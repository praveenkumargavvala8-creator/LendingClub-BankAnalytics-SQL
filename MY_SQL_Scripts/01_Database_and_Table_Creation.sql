
/*
================================================================================
PROJECT NAME : LendingClub Banking Analytics
MODULE       : Database and Table Creation
DATABASE     : lendingclub_bankanalytics
TOOL         : MySQL
PURPOSE      : Create database tables, import CSV datasets, and validate data.

DATASETS:
    1. Finance_1.csv - Loan and Borrower Information
    2. Finance_2.csv - Credit History and Payment Information

================================================================================
*/


-- =============================================================================
-- 1. DATABASE CREATION
-- =============================================================================

CREATE DATABASE IF NOT EXISTS lendingclub_bankanalytics;

USE lendingclub_bankanalytics;


-- =============================================================================
-- 2. FINANCE_1 TABLE CREATION
--    Contains loan details and borrower information.
-- =============================================================================

CREATE TABLE IF NOT EXISTS finance_1 (
    id BIGINT PRIMARY KEY,
    member_id BIGINT,
    loan_amnt DECIMAL(12,2),
    funded_amnt DECIMAL(12,2),
    funded_amnt_inv DECIMAL(12,2),
    term VARCHAR(20),
    int_rate DECIMAL(6,2),
    installment DECIMAL(12,2),
    grade VARCHAR(5),
    sub_grade VARCHAR(5),
    emp_title VARCHAR(255),
    emp_length VARCHAR(30),
    home_ownership VARCHAR(50),
    annual_inc DECIMAL(15,2),
    verification_status VARCHAR(50),
    issue_d VARCHAR(20),
    loan_status VARCHAR(100),
    pymnt_plan VARCHAR(10),
    `desc` TEXT,
    purpose VARCHAR(100),
    title VARCHAR(255),
    zip_code VARCHAR(10),
    addr_state VARCHAR(10),
    dti DECIMAL(8,2)
);


-- =============================================================================
-- 3. IMPORT FINANCE_1 CSV DATA
--    Load borrower and loan information into finance_1.
-- =============================================================================

LOAD DATA LOCAL INFILE
'C:/Users/ADMIN/OneDrive/Desktop/Lendingclub-Banking-Analytics/Datasets/Finance_1.csv'
INTO TABLE finance_1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =============================================================================
-- 4. VALIDATE FINANCE_1 DATA
-- =============================================================================

-- Check total number of records
SELECT COUNT(*) AS total_records
FROM finance_1;

-- Preview imported records
SELECT *
FROM finance_1
LIMIT 10;

-- Check table structure
DESCRIBE finance_1;


-- =============================================================================
-- 5. FINANCE_2 TABLE CREATION
--    Contains borrower credit history, payment, and recovery information.
-- =============================================================================

CREATE TABLE IF NOT EXISTS finance_2 (
    id BIGINT PRIMARY KEY,
    delinq_2yrs INT,
    earliest_cr_line VARCHAR(20),
    inq_last_6mths INT,
    mths_since_last_delinq INT,
    mths_since_last_record INT,
    open_acc INT,
    pub_rec INT,
    revol_bal DECIMAL(15,2),
    revol_util VARCHAR(20),
    total_acc INT,
    initial_list_status VARCHAR(10),
    out_prncp DECIMAL(15,2),
    out_prncp_inv DECIMAL(15,2),
    total_pymnt DECIMAL(15,2),
    total_pymnt_inv DECIMAL(15,2),
    total_rec_prncp DECIMAL(15,2),
    total_rec_int DECIMAL(15,2),
    total_rec_late_fee DECIMAL(15,2),
    recoveries DECIMAL(15,2),
    collection_recovery_fee DECIMAL(15,2),
    last_pymnt_d VARCHAR(20),
    last_pymnt_amnt DECIMAL(15,2),
    next_pymnt_d VARCHAR(20),
    last_credit_pull_d VARCHAR(20)
);


-- =============================================================================
-- 6. IMPORT FINANCE_2 CSV DATA
--    Load credit history and payment information into finance_2.
-- =============================================================================

LOAD DATA LOCAL INFILE
'C:/Users/ADMIN/OneDrive/Desktop/Lendingclub-Banking-Analytics/Datasets/Finance_2.csv'
INTO TABLE finance_2
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


-- =============================================================================
-- 7. VALIDATE FINANCE_2 DATA
-- =============================================================================

-- Check total number of records
SELECT COUNT(*) AS total_records
FROM finance_2;

-- Preview imported records
SELECT *
FROM finance_2
LIMIT 10;

-- Check table structure
DESCRIBE finance_2;


-- =============================================================================
-- 8. FINAL DATABASE VALIDATION
-- =============================================================================

-- Verify both tables are created
SHOW TABLES;

-- Compare record counts across both datasets
SELECT
    'Finance_1' AS table_name,
    COUNT(*) AS total_records
FROM finance_1

UNION ALL

SELECT
    'Finance_2' AS table_name,
    COUNT(*) AS total_records
FROM finance_2;


-- =============================================================================
-- END OF DATABASE AND TABLE CREATION
-- =============================================================================
