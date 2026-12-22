
/*
================================================================================
PROJECT       : LendingClub Banking Analytics
MODULE        : Loan Portfolio, Credit Risk & Funding Analysis
DATABASE      : lendingclub_bankanalytics
TOOL          : MySQL Workbench

OBJECTIVE:
    Analyze LendingClub loan portfolio performance, funding distribution,
    borrower repayment behavior, credit risk, and principal recovery.

BUSINESS AREAS:
    1. Loan Portfolio & Credit Risk Analysis
    2. Loan Funding & Principal Recovery Analysis

SOURCE VIEWS:
    - finance_1_view
    - finance_2_view

================================================================================
*/


-- =============================================================================
-- 1. DATABASE SELECTION AND DATA VALIDATION
-- =============================================================================

USE lendingclub_bankanalytics;

-- Display available tables and views
SHOW FULL TABLES;

-- Preview cleaned loan and borrower information
SELECT *
FROM finance_1_view
LIMIT 10;

-- Preview cleaned credit and payment information
SELECT *
FROM finance_2_view
LIMIT 10;


-- =============================================================================
-- 2. LOAN PORTFOLIO & CREDIT RISK ANALYSIS
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q1. How many loans have been issued?
-- -----------------------------------------------------------------------------

SELECT
    COUNT(id) AS total_loans
FROM finance_1_view;


-- -----------------------------------------------------------------------------
-- Q2. What percentage of loans are fully paid?
-- -----------------------------------------------------------------------------

SELECT
    COUNT(CASE
        WHEN LOWER(TRIM(loan_status)) = 'fully paid' THEN id
    END) AS fully_paid_loans,

    CONCAT(
        ROUND(
            COUNT(CASE
                WHEN LOWER(TRIM(loan_status)) = 'fully paid' THEN id
            END) * 100.0 / NULLIF(COUNT(id), 0),
            2
        ),
        '%'
    ) AS fully_paid_loan_rate

FROM finance_1_view;


-- -----------------------------------------------------------------------------
-- Q3. What is the total loan amount requested?
-- -----------------------------------------------------------------------------

SELECT
    CASE
        WHEN SUM(loan_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(loan_amnt) / 1000000, 2), 'M')
        WHEN SUM(loan_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(loan_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(loan_amnt), 2) AS CHAR)
    END AS total_loan_amount

FROM finance_1_view;


-- -----------------------------------------------------------------------------
-- Q4. How much money was actually funded?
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
-- Q5. What is the average loan size?
-- -----------------------------------------------------------------------------

SELECT
    CASE
        WHEN AVG(loan_amnt) >= 1000
            THEN CONCAT(ROUND(AVG(loan_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(AVG(loan_amnt), 2) AS CHAR)
    END AS average_loan_amount

FROM finance_1_view;


-- -----------------------------------------------------------------------------
-- Q6. How much funding is distributed across verification statuses?
-- -----------------------------------------------------------------------------

SELECT
    verification_status,

    CASE
        WHEN SUM(funded_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt), 2) AS CHAR)
    END AS total_funded_amount

FROM finance_1_view
GROUP BY verification_status
ORDER BY SUM(funded_amnt) DESC;


-- -----------------------------------------------------------------------------
-- Q7. Is the portfolio becoming more concentrated in certain loan categories?
--     Identify the top three loan purposes by funded amount for each year.
-- -----------------------------------------------------------------------------

WITH loan_category AS (

    SELECT
        YEAR(issue_d) AS issued_year,
        purpose,
        SUM(funded_amnt) AS total_funded_amount

    FROM finance_1_view
    GROUP BY YEAR(issue_d), purpose

),

portfolio_concentration AS (

    SELECT
        issued_year,
        purpose,
        total_funded_amount,

        ROW_NUMBER() OVER (
            PARTITION BY issued_year
            ORDER BY total_funded_amount DESC
        ) AS ranking

    FROM loan_category

)

SELECT
    issued_year,
    purpose,

    CASE
        WHEN total_funded_amount >= 1000000
            THEN CONCAT(ROUND(total_funded_amount / 1000000, 2), 'M')
        WHEN total_funded_amount >= 1000
            THEN CONCAT(ROUND(total_funded_amount / 1000, 2), 'K')
        ELSE CAST(ROUND(total_funded_amount, 2) AS CHAR)
    END AS total_funded_amount

FROM portfolio_concentration
WHERE ranking <= 3
ORDER BY issued_year, ranking;


-- -----------------------------------------------------------------------------
-- Q8. Is loan growth accompanied by increasing credit risk?
--     Compare yearly loan growth with the charge-off rate.
-- -----------------------------------------------------------------------------

WITH loan_growth AS (

    SELECT
        YEAR(issue_d) AS issued_year,
        COUNT(id) AS total_loans,
        SUM(loan_amnt) AS total_loan_amount

    FROM finance_1_view
    GROUP BY YEAR(issue_d)

),

credit_risk AS (

    SELECT
        YEAR(issue_d) AS issued_year,

        COUNT(
            CASE
                WHEN LOWER(TRIM(loan_status)) = 'charged off'
                    THEN id
            END
        ) AS charged_off_loans

    FROM finance_1_view
    GROUP BY YEAR(issue_d)

)

SELECT
    lg.issued_year,

    CASE
        WHEN lg.total_loan_amount >= 1000000
            THEN CONCAT(ROUND(lg.total_loan_amount / 1000000, 2), 'M')
        WHEN lg.total_loan_amount >= 1000
            THEN CONCAT(ROUND(lg.total_loan_amount / 1000, 2), 'K')
        ELSE CAST(ROUND(lg.total_loan_amount, 2) AS CHAR)
    END AS total_loan_amount,

    lg.total_loans,
    COALESCE(cr.charged_off_loans, 0) AS charged_off_loans,

    CONCAT(
        ROUND(
            COALESCE(cr.charged_off_loans, 0) * 100.0 /
            NULLIF(lg.total_loans, 0),
            2
        ),
        '%'
    ) AS charged_off_rate

FROM loan_growth lg

LEFT JOIN credit_risk cr
    ON lg.issued_year = cr.issued_year

ORDER BY lg.issued_year;


-- =============================================================================
-- 3. LOAN FUNDING & PRINCIPAL RECOVERY ANALYSIS
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Q9. Compare total loan amount, funded amount, investor-funded amount,
--     and principal recovered.
-- -----------------------------------------------------------------------------

SELECT
    'Total Loan Amount' AS funding_metric,

    CASE
        WHEN SUM(loan_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(loan_amnt) / 1000000, 2), 'M')
        WHEN SUM(loan_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(loan_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(loan_amnt), 2) AS CHAR)
    END AS total_amount

FROM finance_1_view

UNION ALL

SELECT
    'Total Funded Amount',

    CASE
        WHEN SUM(funded_amnt) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt), 2) AS CHAR)
    END

FROM finance_1_view

UNION ALL

SELECT
    'Total Investor Funded Amount',

    CASE
        WHEN SUM(funded_amnt_inv) >= 1000000
            THEN CONCAT(ROUND(SUM(funded_amnt_inv) / 1000000, 2), 'M')
        WHEN SUM(funded_amnt_inv) >= 1000
            THEN CONCAT(ROUND(SUM(funded_amnt_inv) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(funded_amnt_inv), 2) AS CHAR)
    END

FROM finance_1_view

UNION ALL

SELECT
    'Total Principal Recovered',

    CASE
        WHEN SUM(total_rec_prncp) >= 1000000
            THEN CONCAT(ROUND(SUM(total_rec_prncp) / 1000000, 2), 'M')
        WHEN SUM(total_rec_prncp) >= 1000
            THEN CONCAT(ROUND(SUM(total_rec_prncp) / 1000, 2), 'K')
        ELSE CAST(ROUND(SUM(total_rec_prncp), 2) AS CHAR)
    END

FROM finance_2_view;


-- =============================================================================
-- END OF LOAN PORTFOLIO & FUNDING ANALYSIS
-- =============================================================================
