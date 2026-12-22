
-- ============================================================
-- PROJECT   : LendingClub Banking Analytics
-- MODULE    : Credit Risk & Loan Default Analysis
-- DATABASE  : lendingclub_bankanalytics
-- TABLE     : finance_1_view
-- PURPOSE   : Analyze loan defaults, charge-off rates,
--             interest rates, and credit risk segments.
-- ============================================================

USE lendingclub_bankanalytics;


-- ============================================================
-- Q1. How many loans have been issued?
-- BUSINESS OBJECTIVE:
-- Measure the overall size of the loan portfolio.
-- ============================================================

SELECT
    COUNT(id) AS total_loans
FROM finance_1_view;


-- ============================================================
-- Q2. How many loans are charged off?
-- BUSINESS OBJECTIVE:
-- Identify the total volume of loans that have been charged off.
-- ============================================================

SELECT
    COUNT(id) AS total_charged_off_loans
FROM finance_1_view
WHERE LOWER(TRIM(loan_status)) = 'charged off';


-- ============================================================
-- Q3. What is the overall charge-off rate?
-- BUSINESS OBJECTIVE:
-- Measure the percentage of issued loans that were charged off.
-- ============================================================

SELECT
    ROUND(
        SUM(
            CASE
                WHEN LOWER(TRIM(loan_status)) = 'charged off'
                THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(id), 0),
        2
    ) AS charge_off_rate_percentage
FROM finance_1_view;


-- ============================================================
-- Q4. What is the average interest rate?
-- BUSINESS OBJECTIVE:
-- Understand the average interest rate across the loan portfolio.
-- ============================================================

SELECT
    CONCAT(ROUND(AVG(int_rate), 2), '%') AS average_interest_rate
FROM finance_1_view;


-- ============================================================
-- Q5. Which credit grades have the highest number of
--     charged-off loans?
-- BUSINESS OBJECTIVE:
-- Identify the credit grades contributing the largest
-- number of charged-off loans.
-- ============================================================

SELECT
    grade,
    COUNT(id) AS total_charged_off_loans
FROM finance_1_view
WHERE LOWER(TRIM(loan_status)) = 'charged off'
GROUP BY grade
ORDER BY total_charged_off_loans DESC
LIMIT 3;


-- ============================================================
-- Q6. Which combinations of loan purpose, grade, sub-grade,
--     loan term, employment length, and home ownership
--     have the highest charge-off rates?
-- BUSINESS OBJECTIVE:
-- Identify potentially higher-risk loan and borrower segments.
--
-- NOTE:
-- Groups with 25 or fewer loans are excluded to reduce the
-- influence of small sample sizes.
-- ============================================================

SELECT
    purpose,
    grade,
    sub_grade,
    term,
    emp_length,
    home_ownership,

    COUNT(id) AS total_loans,

    SUM(
        CASE
            WHEN LOWER(TRIM(loan_status)) = 'charged off'
            THEN 1
            ELSE 0
        END
    ) AS total_charged_off_loans,

    ROUND(
        SUM(
            CASE
                WHEN LOWER(TRIM(loan_status)) = 'charged off'
                THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(id), 0),
        2
    ) AS charge_off_rate_percentage

FROM finance_1_view

GROUP BY
    purpose,
    grade,
    sub_grade,
    term,
    emp_length,
    home_ownership

HAVING COUNT(id) > 25

ORDER BY
    charge_off_rate_percentage DESC,
    total_loans DESC;


-- ============================================================
-- Q7. Which loan purposes have the highest number of
--     charged-off loans?
-- BUSINESS OBJECTIVE:
-- Identify loan purposes contributing the largest
-- number of charged-off loans.
-- ============================================================

SELECT
    purpose,
    COUNT(id) AS total_charged_off_loans
FROM finance_1_view
WHERE LOWER(TRIM(loan_status)) = 'charged off'
GROUP BY purpose
ORDER BY total_charged_off_loans DESC
LIMIT 3;


-- ============================================================
-- END OF CREDIT RISK & LOAN DEFAULT ANALYSIS
-- ============================================================
