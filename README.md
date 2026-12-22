# LendingClub Banking Analytics – SQL Project

## Project Overview

This project analyzes LendingClub loan data using **MySQL** to evaluate loan portfolio performance, funding distribution, borrower repayment behavior, and credit risk.

The objective is to extract meaningful business insights through SQL queries and support data-driven lending and risk management decisions.

## Business Objectives

- Analyze overall loan portfolio size and lending activity.
- Evaluate loan amounts, funded amounts, and principal recovery.
- Understand funding distribution across loan purposes, states, and borrower segments.
- Analyze loan repayment performance and charge-off rates.
- Identify credit grades and borrower segments associated with higher charge-off rates.
- Examine loan portfolio concentration and yearly credit risk trends.

## Tools & Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Language:** SQL

## Dataset Description

The analysis uses two datasets:

| Dataset | Description |
|---|---|
| `finance_1` | Loan details, borrower information, loan purpose, credit grades, and employment details. |
| `finance_2` | Credit history, payment details, outstanding principal, and recovery information. |

The datasets are connected using the common `id` column.

## Project Workflow

1. Database and table creation.
2. Importing loan datasets into MySQL.
3. Data validation and cleaning.
4. Creating cleaned SQL views.
5. Performing loan portfolio and lending analysis.
6. Evaluating borrower repayment and credit risk.
7. Deriving business insights from query results.

## SQL Analysis

### 1. Loan Portfolio & Credit Risk Analysis

- Total number of issued loans.
- Fully paid loan percentage.
- Total loan amount and funded amount.
- Average loan amount.
- Funding distribution by verification status.
- Loan portfolio concentration.
- Loan growth compared with credit risk trends.

### 2. Loan Portfolio & Lending Analysis

- Total loans and funded amounts.
- Average funded amount.
- Funding distribution by loan purpose.
- State-wise funding analysis.
- Funding across home ownership categories.
- Loan exposure across credit grades, purposes, and loan terms.

### 3. Credit Risk & Loan Default Analysis

- Total charged-off loans.
- Overall charge-off rate.
- Average interest rate.
- Charged-off loans across credit grades.
- Charge-off rates across combinations of loan purpose, grade, sub-grade, loan term, employment length, and home ownership.
- Loan purposes with the highest charge-off counts.

## SQL Concepts Used

- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`
- Conditional logic: `CASE WHEN`
- Data grouping: `GROUP BY`, `HAVING`
- Sorting and filtering: `ORDER BY`, `WHERE`, `LIMIT`
- Joins and common table expressions (CTEs)
- Window functions: `ROW_NUMBER()`
- Data cleaning and transformation
- Date conversion and string functions
- Percentage calculations and rounding

## Key Business Value

This analysis helps understand lending performance, funding distribution, borrower repayment patterns, and credit risk exposure. It also supports identifying potentially higher-risk loan segments for closer monitoring.

============================================================================================

## About Me

Praveen Kumar Gavvala

Aspiring Data Analyst | MBA-Business Analytics & Finance | Data Analytics

Interested in transforming raw data into meaningful business insights and supporting better business decisions through analytics.

Technical Skills

• Excel
• SQL
• Power BI
• DAX
• Power Query
• Data Analysis & Visualization

Career Objective

Seeking an opportunity as a Data Analyst where I can apply analytical skills, solve business problems, and contribute to data-driven decision-making.
