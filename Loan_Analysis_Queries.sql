-- Creating the table
CREATE TABLE public.loan_data (
    id BIGINT,
    loan_amnt DOUBLE PRECISION,
    funded_amnt DOUBLE PRECISION,
    funded_amnt_inv DOUBLE PRECISION,
    term TEXT,
    int_rate DOUBLE PRECISION,
    installment DOUBLE PRECISION,
    grade TEXT,
    sub_grade TEXT,
    emp_title TEXT,
    emp_length TEXT,
    home_ownership TEXT,
    annual_inc DOUBLE PRECISION,
    verification_status TEXT,
    issue_d DATE,
    loan_status TEXT,
    pymnt_plan TEXT,
    purpose TEXT,
    title TEXT,
    zip_code TEXT,
    addr_state TEXT,
    dti DOUBLE PRECISION,
    delinq_2yrs DOUBLE PRECISION,
    earliest_cr_line DATE,
    fico_range_low DOUBLE PRECISION,
    fico_range_high DOUBLE PRECISION,
    inq_last_6mths DOUBLE PRECISION,
    open_acc DOUBLE PRECISION,
    pub_rec DOUBLE PRECISION,
    revol_bal DOUBLE PRECISION,
    revol_util DOUBLE PRECISION,
    total_acc DOUBLE PRECISION,
    initial_list_status TEXT,
    out_prncp DOUBLE PRECISION,
    out_prncp_inv DOUBLE PRECISION,
    total_pymnt DOUBLE PRECISION,
    total_pymnt_inv DOUBLE PRECISION,
    total_rec_prncp DOUBLE PRECISION,
    total_rec_int DOUBLE PRECISION,
    total_rec_late_fee DOUBLE PRECISION,
    recoveries DOUBLE PRECISION,
    collection_recovery_fee DOUBLE PRECISION,
    last_pymnt_d DATE,
    last_pymnt_amnt DOUBLE PRECISION,
    last_credit_pull_d DATE,
    last_fico_range_high DOUBLE PRECISION,
    last_fico_range_low DOUBLE PRECISION,
    collections_12_mths_ex_med DOUBLE PRECISION,
    policy_code DOUBLE PRECISION,
    application_type TEXT,
    acc_now_delinq DOUBLE PRECISION,
    tot_coll_amt DOUBLE PRECISION,
    tot_cur_bal DOUBLE PRECISION,
    open_acc_6m DOUBLE PRECISION,
    open_act_il DOUBLE PRECISION,
    open_il_12m DOUBLE PRECISION,
    open_il_24m DOUBLE PRECISION,
    mths_since_rcnt_il DOUBLE PRECISION,
    total_bal_il DOUBLE PRECISION,
    il_util DOUBLE PRECISION,
    open_rv_12m DOUBLE PRECISION,
    open_rv_24m DOUBLE PRECISION,
    max_bal_bc DOUBLE PRECISION,
    all_util DOUBLE PRECISION,
    total_rev_hi_lim DOUBLE PRECISION,
    inq_fi DOUBLE PRECISION,
    total_cu_tl DOUBLE PRECISION,
    inq_last_12m DOUBLE PRECISION,
    acc_open_past_24mths DOUBLE PRECISION,
    avg_cur_bal DOUBLE PRECISION,
    bc_open_to_buy DOUBLE PRECISION,
    bc_util DOUBLE PRECISION,
    chargeoff_within_12_mths DOUBLE PRECISION,
    delinq_amnt DOUBLE PRECISION,
    mo_sin_old_il_acct DOUBLE PRECISION,
    mo_sin_old_rev_tl_op DOUBLE PRECISION,
    mo_sin_rcnt_rev_tl_op DOUBLE PRECISION,
    mo_sin_rcnt_tl DOUBLE PRECISION,
    mort_acc DOUBLE PRECISION,
    mths_since_recent_bc DOUBLE PRECISION,
    mths_since_recent_inq DOUBLE PRECISION,
    num_accts_ever_120_pd DOUBLE PRECISION,
    num_actv_bc_tl DOUBLE PRECISION,
    num_actv_rev_tl DOUBLE PRECISION,
    num_bc_sats DOUBLE PRECISION,
    num_bc_tl DOUBLE PRECISION,
    num_il_tl DOUBLE PRECISION,
    num_op_rev_tl DOUBLE PRECISION,
    num_rev_accts DOUBLE PRECISION,
    num_rev_tl_bal_gt_0 DOUBLE PRECISION,
    num_sats DOUBLE PRECISION,
    num_tl_120dpd_2m DOUBLE PRECISION,
    num_tl_30dpd DOUBLE PRECISION,
    num_tl_90g_dpd_24m DOUBLE PRECISION,
    num_tl_op_past_12m DOUBLE PRECISION,
    pct_tl_nvr_dlq DOUBLE PRECISION,
    percent_bc_gt_75 DOUBLE PRECISION,
    pub_rec_bankruptcies DOUBLE PRECISION,
    tax_liens DOUBLE PRECISION,
    tot_hi_cred_lim DOUBLE PRECISION,
    total_bal_ex_mort DOUBLE PRECISION,
    total_bc_limit DOUBLE PRECISION,
    total_il_high_credit_limit DOUBLE PRECISION,
    hardship_flag TEXT,
    disbursement_method TEXT,
    debt_settlement_flag TEXT
);

-- Importing the data 
COPY public.loan_data
FROM 'D:\DATA ANALYST\02_Projects\P2_Loan_Default_Risk_Analysis\Loan_Default_Accepted_Cleaned.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    QUOTE '"',
    ENCODING 'UTF8'
);

-- =========================================================
-- LOAN DEFAULT RISK ANALYSIS
-- SQL DATA VALIDATION
-- =========================================================


-- 1. CHECK TOTAL ROWS
-- Expected: 8406

SELECT COUNT(*) AS total_rows
FROM public.loan_data;


-- =========================================================
-- 2. CHECK TOTAL NUMBER OF COLUMNS
-- Expected: 106
-- =========================================================

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'loan_data';


-- =========================================================
-- 3. CHECK COLUMN NAMES AND DATA TYPES
-- =========================================================

SELECT
    ordinal_position,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'loan_data'
ORDER BY ordinal_position;


-- =========================================================
-- 4. CHECK DATE COLUMNS
-- =========================================================

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'loan_data'
  AND column_name IN (
      'issue_d',
      'earliest_cr_line',
      'last_pymnt_d',
      'last_credit_pull_d'
  )
ORDER BY ordinal_position;


-- =========================================================
-- 5. CHECK NULL VALUES
-- =========================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) - COUNT(id) AS missing_id,
    COUNT(*) - COUNT(loan_amnt) AS missing_loan_amnt,
    COUNT(*) - COUNT(funded_amnt) AS missing_funded_amnt,
    COUNT(*) - COUNT(int_rate) AS missing_int_rate,
    COUNT(*) - COUNT(grade) AS missing_grade,
    COUNT(*) - COUNT(annual_inc) AS missing_annual_inc,
    COUNT(*) - COUNT(loan_status) AS missing_loan_status,
    COUNT(*) - COUNT(dti) AS missing_dti,
    COUNT(*) - COUNT(fico_range_low) AS missing_fico_low,
    COUNT(*) - COUNT(fico_range_high) AS missing_fico_high,
    COUNT(*) - COUNT(purpose) AS missing_purpose,
    COUNT(*) - COUNT(issue_d) AS missing_issue_date,
    COUNT(*) - COUNT(last_pymnt_d) AS missing_last_payment_date
FROM public.loan_data;


-- =========================================================
-- 6. CHECK DUPLICATE IDs
-- Expected: 0 duplicate IDs
-- =========================================================

SELECT
    id,
    COUNT(*) AS duplicate_count
FROM public.loan_data
GROUP BY id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


-- =========================================================
-- 7. CHECK TOTAL UNIQUE IDs
-- =========================================================

SELECT
    COUNT(DISTINCT id) AS unique_ids
FROM public.loan_data;


-- =========================================================
-- 8. CHECK LOAN STATUS VALUES
-- =========================================================

SELECT
    loan_status,
    COUNT(*) AS loan_count
FROM public.loan_data
GROUP BY loan_status
ORDER BY loan_count DESC;


-- =========================================================
-- 9. CHECK LOAN STATUS INCLUDING PERCENTAGE
-- =========================================================

SELECT
    loan_status,
    COUNT(*) AS loan_count,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM public.loan_data
GROUP BY loan_status
ORDER BY loan_count DESC;


-- =========================================================
-- 10. CHECK NUMERIC RANGE
-- =========================================================

SELECT
    MIN(loan_amnt) AS min_loan_amount,
    MAX(loan_amnt) AS max_loan_amount,

    MIN(int_rate) AS min_interest_rate,
    MAX(int_rate) AS max_interest_rate,

    MIN(annual_inc) AS min_income,
    MAX(annual_inc) AS max_income,

    MIN(dti) AS min_dti,
    MAX(dti) AS max_dti,

    MIN(fico_range_low) AS min_fico_low,
    MAX(fico_range_high) AS max_fico_high
FROM public.loan_data;


-- =========================================================
-- 11. CHECK NEGATIVE VALUES
-- Important financial sanity check
-- =========================================================

SELECT
    COUNT(*) AS negative_loan_amounts
FROM public.loan_data
WHERE loan_amnt < 0;


SELECT
    COUNT(*) AS negative_income
FROM public.loan_data
WHERE annual_inc < 0;


SELECT
    COUNT(*) AS negative_interest_rates
FROM public.loan_data
WHERE int_rate < 0;


SELECT
    COUNT(*) AS negative_dti
FROM public.loan_data
WHERE dti < 0;


-- =========================================================
-- 12. CHECK IMPORTANT CATEGORICAL VARIABLES
-- =========================================================

SELECT
    grade,
    COUNT(*) AS loan_count
FROM public.loan_data
GROUP BY grade
ORDER BY grade;


SELECT
    purpose,
    COUNT(*) AS loan_count
FROM public.loan_data
GROUP BY purpose
ORDER BY loan_count DESC;


SELECT
    home_ownership,
    COUNT(*) AS loan_count
FROM public.loan_data
GROUP BY home_ownership
ORDER BY loan_count DESC;


-- =========================================================
-- 13. CHECK EMPLOYMENT LENGTH
-- =========================================================

SELECT
    emp_length,
    COUNT(*) AS loan_count
FROM public.loan_data
GROUP BY emp_length
ORDER BY loan_count DESC;


-- =========================================================
-- 14. CHECK APPLICATION TYPE
-- =========================================================

SELECT
    application_type,
    COUNT(*) AS loan_count
FROM public.loan_data
GROUP BY application_type
ORDER BY loan_count DESC;


-- =========================================================
-- 15. CHECK INTEREST RATE
-- =========================================================

SELECT
    MIN(int_rate) AS minimum_rate,
    MAX(int_rate) AS maximum_rate,
    ROUND(AVG(int_rate)::numeric, 2) AS average_rate
FROM public.loan_data;


-- =========================================================
-- 16. CHECK LOAN AMOUNT
-- =========================================================

SELECT
    MIN(loan_amnt) AS minimum_loan,
    MAX(loan_amnt) AS maximum_loan,
    ROUND(AVG(loan_amnt)::numeric, 2) AS average_loan
FROM public.loan_data;


-- =========================================================
-- 17. CHECK ANNUAL INCOME
-- =========================================================

SELECT
    MIN(annual_inc) AS minimum_income,
    MAX(annual_inc) AS maximum_income,
    ROUND(AVG(annual_inc)::numeric, 2) AS average_income
FROM public.loan_data;


-- =========================================================
-- 18. CHECK FICO SCORE
-- =========================================================

SELECT
    MIN(fico_range_low) AS minimum_fico,
    MAX(fico_range_high) AS maximum_fico,
    ROUND(
        AVG((fico_range_low + fico_range_high) / 2)::numeric,
        2
    ) AS average_fico
FROM public.loan_data;


-- =========================================================
-- 19. CHECK DTI
-- =========================================================

SELECT
    MIN(dti) AS minimum_dti,
    MAX(dti) AS maximum_dti,
    ROUND(AVG(dti)::numeric, 2) AS average_dti
FROM public.loan_data;


-- =========================================================
-- 20. FINAL DATASET CHECK
-- =========================================================

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_ids,
    COUNT(*) - COUNT(id) AS missing_ids
FROM public.loan_data;

-- ============================================================
-- LOAN DEFAULT RISK ANALYSIS
-- SQL BUSINESS ANALYSIS
-- ============================================================

-- 1. What is the overall loan portfolio size and default rate?

SELECT
    COUNT(*) AS total_completed_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off');


-- 2. What is the distribution of loan status across the portfolio?

SELECT
    loan_status,
    COUNT(*) AS number_of_loans
FROM public.loan_data
GROUP BY loan_status
ORDER BY number_of_loans DESC;


-- 3. Which loan grades have the highest observed default rates?

SELECT
    grade,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY grade
ORDER BY default_rate DESC;


-- 4. How does FICO score relate to observed default rates?

WITH fico_groups AS (
    SELECT
        CASE
            WHEN (fico_range_low + fico_range_high) / 2 < 680 THEN '650-680'
            WHEN (fico_range_low + fico_range_high) / 2 < 700 THEN '680-700'
            WHEN (fico_range_low + fico_range_high) / 2 < 720 THEN '700-720'
            WHEN (fico_range_low + fico_range_high) / 2 < 740 THEN '720-740'
            WHEN (fico_range_low + fico_range_high) / 2 < 760 THEN '740-760'
            WHEN (fico_range_low + fico_range_high) / 2 < 780 THEN '760-780'
            WHEN (fico_range_low + fico_range_high) / 2 < 800 THEN '780-800'
            ELSE '800-850'
        END AS fico_group,
        loan_status
    FROM public.loan_data
    WHERE loan_status IN ('Fully Paid', 'Charged Off')
)
SELECT
    fico_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM fico_groups
GROUP BY fico_group
ORDER BY fico_group;


-- 5. How does DTI relate to observed default rates?

SELECT
    CASE
        WHEN dti < 10 THEN '0-10'
        WHEN dti < 20 THEN '10-20'
        WHEN dti < 30 THEN '20-30'
        WHEN dti < 40 THEN '30-40'
        ELSE '40+'
    END AS dti_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY dti_group
ORDER BY dti_group;


-- 6. How does interest rate relate to observed default rates?

SELECT
    CASE
        WHEN int_rate < 8 THEN '0-8%'
        WHEN int_rate < 12 THEN '8-12%'
        WHEN int_rate < 16 THEN '12-16%'
        WHEN int_rate < 20 THEN '16-20%'
        WHEN int_rate < 24 THEN '20-24%'
        ELSE '24%+'
    END AS interest_rate_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY interest_rate_group
ORDER BY interest_rate_group;


-- 7. How does loan amount relate to observed default rates?

SELECT
    CASE
        WHEN loan_amnt < 5000 THEN '0-5K'
        WHEN loan_amnt < 10000 THEN '5-10K'
        WHEN loan_amnt < 15000 THEN '10-15K'
        WHEN loan_amnt < 20000 THEN '15-20K'
        WHEN loan_amnt < 25000 THEN '20-25K'
        WHEN loan_amnt < 30000 THEN '25-30K'
        ELSE '30K+'
    END AS loan_amount_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY loan_amount_group
ORDER BY loan_amount_group;


-- 8. How does annual income relate to observed default rates?

SELECT
    CASE
        WHEN annual_inc < 30000 THEN 'Below 30K'
        WHEN annual_inc < 50000 THEN '30K-50K'
        WHEN annual_inc < 75000 THEN '50K-75K'
        WHEN annual_inc < 100000 THEN '75K-100K'
        WHEN annual_inc < 150000 THEN '100K-150K'
        ELSE '150K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY income_group
ORDER BY income_group;


-- 9. Which employment length groups have the highest observed default rates?

SELECT
    emp_length,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY emp_length
ORDER BY default_rate DESC;


-- 10. Which loan purposes have the highest observed default rates?

SELECT
    purpose,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY purpose
ORDER BY default_rate DESC;


-- 11. Which home ownership groups have the highest observed default rates?

SELECT
    home_ownership,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY home_ownership
ORDER BY default_rate DESC;


-- 12. Which states have the highest observed default rates?

SELECT
    addr_state,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY addr_state
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC;


-- 13. Which income segments have both high loan volume and high default rates?

SELECT
    CASE
        WHEN annual_inc < 30000 THEN 'Below 30K'
        WHEN annual_inc < 50000 THEN '30K-50K'
        WHEN annual_inc < 75000 THEN '50K-75K'
        WHEN annual_inc < 100000 THEN '75K-100K'
        WHEN annual_inc < 150000 THEN '100K-150K'
        ELSE '150K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY income_group
ORDER BY total_loans DESC, default_rate DESC;


-- 14. Which employment and income combinations have higher observed default rates?

SELECT
    emp_length,
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY emp_length, income_group
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC;


-- 15. Which FICO and DTI combinations have the highest observed default rates?

WITH borrower_groups AS (
    SELECT
        CASE
            WHEN (fico_range_low + fico_range_high) / 2 < 700 THEN 'Below 700'
            WHEN (fico_range_low + fico_range_high) / 2 < 740 THEN '700-740'
            WHEN (fico_range_low + fico_range_high) / 2 < 780 THEN '740-780'
            ELSE '780+'
        END AS fico_group,
        CASE
            WHEN dti < 20 THEN 'Below 20'
            WHEN dti < 30 THEN '20-30'
            ELSE '30+'
        END AS dti_group,
        loan_status
    FROM public.loan_data
    WHERE loan_status IN ('Fully Paid', 'Charged Off')
)
SELECT
    fico_group,
    dti_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM borrower_groups
GROUP BY fico_group, dti_group
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC;


-- 16. Which loan grade and income combinations have the highest observed default rates?

SELECT
    grade,
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY grade, income_group
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC;


-- 17. Which loan grade and interest rate combinations have the highest observed default rates?

SELECT
    grade,
    CASE
        WHEN int_rate < 12 THEN 'Below 12%'
        WHEN int_rate < 16 THEN '12-16%'
        WHEN int_rate < 20 THEN '16-20%'
        ELSE '20%+'
    END AS interest_rate_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY grade, interest_rate_group
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC;


-- 18. Which customer segments have both high default rates and significant loan exposure?

SELECT
    grade,
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    SUM(loan_amnt) AS total_loan_exposure,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY grade, income_group
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC, total_loan_exposure DESC;


-- 19. Which borrower profiles have multiple high-risk characteristics?

SELECT
    id,
    grade,
    annual_inc,
    dti,
    int_rate,
    loan_amnt,
    (fico_range_low + fico_range_high) / 2 AS avg_fico,
    CASE
        WHEN grade IN ('E', 'F', 'G') THEN 1 ELSE 0
    END
    +
    CASE
        WHEN dti >= 30 THEN 1 ELSE 0
    END
    +
    CASE
        WHEN int_rate >= 20 THEN 1 ELSE 0
    END
    +
    CASE
        WHEN (fico_range_low + fico_range_high) / 2 < 680 THEN 1 ELSE 0
    END AS risk_factor_count
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
ORDER BY risk_factor_count DESC, dti DESC
LIMIT 100;


-- 20. Which loan grades have the highest total defaulted loan amount?

SELECT
    grade,
    COUNT(*) AS defaulted_loans,
    SUM(loan_amnt) AS defaulted_loan_amount
FROM public.loan_data
WHERE loan_status = 'Charged Off'
GROUP BY grade
ORDER BY defaulted_loan_amount DESC;


-- 21. Which loan purposes have the highest defaulted loan exposure?

SELECT
    purpose,
    COUNT(*) AS defaulted_loans,
    SUM(loan_amnt) AS defaulted_loan_amount
FROM public.loan_data
WHERE loan_status = 'Charged Off'
GROUP BY purpose
ORDER BY defaulted_loan_amount DESC;


-- 22. Which loan grades have the highest outstanding principal exposure?

SELECT
    grade,
    COUNT(*) AS total_loans,
    SUM(out_prncp) AS outstanding_principal
FROM public.loan_data
GROUP BY grade
ORDER BY outstanding_principal DESC;


-- 23. Which borrower segments have the highest outstanding loan exposure?

SELECT
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS income_group,
    home_ownership,
    COUNT(*) AS total_loans,
    SUM(out_prncp) AS outstanding_principal
FROM public.loan_data
GROUP BY income_group, home_ownership
ORDER BY outstanding_principal DESC;


-- 24. Which loan grades and borrower segments have the highest delinquency rates?

SELECT
    grade,
    CASE
        WHEN dti < 20 THEN 'Below 20'
        WHEN dti < 30 THEN '20-30'
        ELSE '30+'
    END AS dti_group,
    COUNT(*) AS total_loans,
    COUNT(
        CASE
            WHEN delinq_2yrs > 0 THEN 1
        END
    ) AS delinquent_loans,
    ROUND(
        COUNT(CASE WHEN delinq_2yrs > 0 THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS delinquency_rate
FROM public.loan_data
GROUP BY grade, dti_group
HAVING COUNT(*) >= 20
ORDER BY delinquency_rate DESC;


-- 25. How much has been recovered from charged-off loans?

SELECT
    COUNT(*) AS charged_off_loans,
    SUM(loan_amnt) AS charged_off_amount,
    SUM(recoveries) AS total_recoveries
FROM public.loan_data
WHERE loan_status = 'Charged Off';


-- 26. Which loan grades have the highest recovery rates?

SELECT
    grade,
    COUNT(*) AS charged_off_loans,
    SUM(loan_amnt) AS charged_off_amount,
    SUM(recoveries) AS total_recoveries,
    ROUND(
        SUM(recoveries) * 100.0 / NULLIF(SUM(loan_amnt), 0),
        2
    ) AS recovery_rate
FROM public.loan_data
WHERE loan_status = 'Charged Off'
GROUP BY grade
ORDER BY recovery_rate DESC;


-- 27. Which loan purposes have the highest recovery rates?

SELECT
    purpose,
    COUNT(*) AS charged_off_loans,
    SUM(loan_amnt) AS charged_off_amount,
    SUM(recoveries) AS total_recoveries,
    ROUND(
        SUM(recoveries) * 100.0 / NULLIF(SUM(loan_amnt), 0),
        2
    ) AS recovery_rate
FROM public.loan_data
WHERE loan_status = 'Charged Off'
GROUP BY purpose
ORDER BY recovery_rate DESC;


-- 28. Which borrower segments have the highest financial loss after recoveries?

SELECT
    grade,
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS income_group,
    SUM(loan_amnt) AS defaulted_amount,
    SUM(recoveries) AS recoveries,
    SUM(loan_amnt) - SUM(recoveries) AS financial_loss
FROM public.loan_data
WHERE loan_status = 'Charged Off'
GROUP BY grade, income_group
ORDER BY financial_loss DESC;


-- 29. Which customer segments have the highest observed loan default rates?

SELECT
    grade,
    home_ownership,
    CASE
        WHEN annual_inc < 50000 THEN 'Below 50K'
        WHEN annual_inc < 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) AS defaulted_loans,
    ROUND(
        COUNT(CASE WHEN loan_status = 'Charged Off' THEN 1 END) * 100.0
        / COUNT(*),
        2
    ) AS default_rate
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
GROUP BY grade, home_ownership, income_group
HAVING COUNT(*) >= 20
ORDER BY default_rate DESC;


-- 30. Which applications should be prioritized for manual review
-- based on multiple historical risk indicators?

SELECT
    id,
    grade,
    annual_inc,
    loan_amnt,
    int_rate,
    dti,
    (fico_range_low + fico_range_high) / 2 AS avg_fico,
    purpose,
    emp_length,
    CASE
        WHEN grade IN ('E', 'F', 'G') THEN 1 ELSE 0
    END
    +
    CASE
        WHEN dti >= 30 THEN 1 ELSE 0
    END
    +
    CASE
        WHEN int_rate >= 20 THEN 1 ELSE 0
    END
    +
    CASE
        WHEN (fico_range_low + fico_range_high) / 2 < 680 THEN 1 ELSE 0
    END AS risk_factor_count
FROM public.loan_data
WHERE loan_status IN ('Fully Paid', 'Charged Off')
ORDER BY risk_factor_count DESC
LIMIT 100;