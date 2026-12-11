-- Bank Loan Analytics: SQL analysis
-- Compatible with PostgreSQL. The dataset is synthetic and for learning purposes.

-- 1. Overall portfolio KPIs
SELECT
    COUNT(*) AS total_loan_applications,
    SUM(loan_amount) AS total_funded_amount,
    SUM(total_payment) AS total_amount_received,
    ROUND(AVG(interest_rate), 2) AS average_interest_rate,
    ROUND(AVG(dti), 2) AS average_dti
FROM bank_loan_data;

-- 2. Good loans (Fully Paid or Current) vs. bad loans (Charged Off)
SELECT
    CASE WHEN loan_status IN ('Fully Paid', 'Current') THEN 'Good Loan'
         ELSE 'Bad Loan' END AS loan_category,
    COUNT(*) AS applications,
    SUM(loan_amount) AS funded_amount,
    SUM(total_payment) AS amount_received
FROM bank_loan_data
GROUP BY 1
ORDER BY 1;

-- 3. Monthly funded amount and applications
SELECT
    DATE_TRUNC('month', issue_date)::date AS issue_month,
    COUNT(*) AS applications,
    SUM(loan_amount) AS funded_amount,
    SUM(total_payment) AS amount_received
FROM bank_loan_data
GROUP BY 1
ORDER BY 1;

-- 4. Loan status breakdown
SELECT loan_status, COUNT(*) AS applications,
       SUM(loan_amount) AS funded_amount,
       ROUND(AVG(interest_rate), 2) AS avg_interest_rate
FROM bank_loan_data
GROUP BY loan_status
ORDER BY applications DESC;

-- 5. Grade-wise risk analysis
SELECT grade, COUNT(*) AS applications,
       SUM(loan_amount) AS funded_amount,
       ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
       ROUND(AVG(dti), 2) AS avg_dti,
       SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS charged_off_count
FROM bank_loan_data
GROUP BY grade
ORDER BY grade;

-- 6. Purpose-wise loan demand
SELECT purpose, COUNT(*) AS applications, SUM(loan_amount) AS funded_amount
FROM bank_loan_data
GROUP BY purpose
ORDER BY funded_amount DESC;

-- 7. State-wise loan demand
SELECT state, COUNT(*) AS applications, SUM(loan_amount) AS funded_amount
FROM bank_loan_data
GROUP BY state
ORDER BY funded_amount DESC;

-- 8. Term comparison
SELECT term_months, COUNT(*) AS applications,
       ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
       ROUND(AVG(dti), 2) AS avg_dti,
       SUM(CASE WHEN loan_status = 'Charged Off' THEN loan_amount ELSE 0 END) AS charged_off_amount
FROM bank_loan_data
GROUP BY term_months
ORDER BY term_months;
