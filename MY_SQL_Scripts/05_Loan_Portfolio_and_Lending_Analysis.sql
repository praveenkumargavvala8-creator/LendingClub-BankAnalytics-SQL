
/*
================================================================================
PROJECT       : LendingClub Banking Analytics
MODULE        : Loan Portfolio & Lending Analysis
DATABASE      : lendingclub_bankanalytics
TOOL          : MySQL Workbench

OBJECTIVE:
    Analyze loan funding distribution across different loan purposes,
    geographical regions, home ownership categories, loan grades,
    and repayment terms.

SOURCE VIEW:
    finance_1_view

BUSINESS AREAS:
    1. Overall Lending Performance
    2. Loan Purpose Funding Analysis
    3. Geographical Funding Analysis
    4. Home Ownership Funding Analysis
    5. Loan Grade and Term Exposure Analysis

================================================================================
*/


-- =============================================================================
-- 1. DATABASE SELECTION
-- =============================================================================

USE lendingclub_bankanalytics;


-- =============================================================================
-- 2. OVERALL LENDING PERFORMANCE
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q1. How many loans have been issued?
-- -----------------------------------------------------------------------------

SELECT
    COUNT(id) AS total_loans
FROM finance_1_view;


-- -----------------------------------------------------------------------------
-- Q2. How much money was actually funded?
-- -----------------------------------------------------------------------------

SELECT
    CASE
        WHEN SUM(funded_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt), 2) AS CHAR)
    END AS total_funded_amount

FROM finance_1_view;


-- -----------------------------------------------------------------------------
-- Q3. What is the average funded amount per loan?
-- -----------------------------------------------------------------------------

SELECT
    CASE
        WHEN AVG(funded_amnt) >= 1000
            THEN CONCAT(ROUND(AVG(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(AVG(funded_amnt), 2) AS CHAR)
    END AS average_funded_amount

FROM finance_1_view;


-- =============================================================================
-- 3. LOAN PURPOSE FUNDING ANALYSIS
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q4. Which loan purposes receive the highest funding?
--     Identify the top three loan purposes by total funded amount.
-- -----------------------------------------------------------------------------

SELECT
    purpose,

    CASE
        WHEN SUM(funded_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt), 2) AS CHAR)
    END AS total_funded_amount

FROM finance_1_view

GROUP BY purpose

ORDER BY SUM(funded_amnt) DESC

LIMIT 3;


-- =============================================================================
-- 4. GEOGRAPHICAL FUNDING ANALYSIS
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q5. Which states receive the highest funded amounts?
--     Identify the top five states by total funded amount.
-- -----------------------------------------------------------------------------

SELECT
    addr_state AS state,

    CASE
        WHEN SUM(funded_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt), 2) AS CHAR)
    END AS total_funded_amount

FROM finance_1_view

GROUP BY addr_state

ORDER BY SUM(funded_amnt) DESC

LIMIT 5;


-- =============================================================================
-- 5. HOME OWNERSHIP FUNDING ANALYSIS
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q6. How does funding differ across home ownership categories?
--     Compare total funded amounts across ownership categories.
-- -----------------------------------------------------------------------------

SELECT
    home_ownership,

    CASE
        WHEN SUM(funded_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt), 2) AS CHAR)
    END AS total_funded_amount

FROM finance_1_view

GROUP BY home_ownership

ORDER BY SUM(funded_amnt) DESC;


-- =============================================================================
-- 6. LOAN GRADE & TERM EXPOSURE ANALYSIS
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q7. Which combinations of grade, purpose, and loan term account for
--     the largest loan exposure?
--
--     Compare loan amounts across 36-month and 60-month loan terms.
-- -----------------------------------------------------------------------------

SELECT
    grade,
    purpose,

    COUNT(id) AS total_loans,

    -- Exposure from 36-month loans
    SUM(
        CASE
            WHEN TRIM(term) = '36 months'
                THEN loan_amnt
            ELSE 0
        END
    ) AS exposure_36_months,

    -- Exposure from 60-month loans
    SUM(
        CASE
            WHEN TRIM(term) = '60 months'
                THEN loan_amnt
            ELSE 0
        END
    ) AS exposure_60_months,

    -- Combined loan exposure
    CASE
        WHEN SUM(loan_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(loan_amnt) / 1000000, 2), 'M')
        WHEN SUM(loan_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(loan_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(loan_amnt), 2) AS CHAR)
    END AS total_loan_exposure

FROM finance_1_view

GROUP BY
    grade,
    purpose

ORDER BY
    SUM(loan_amnt) DESC;


-- =============================================================================
-- END OF LOAN PORTFOLIO & LENDING ANALYSIS
-- =============================================================================
