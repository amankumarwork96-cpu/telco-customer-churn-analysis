-- ============================================================
-- TELCO CUSTOMER CHURN DEEP DIVE — SQL ANALYSIS
-- Author : Aman Kumar | BBA Final Year | UNO Minda Intern
-- Dataset: IBM Telco Customer Churn (7,043 customers)
-- Goal   : Identify WHY customers churn + build a Churn Playbook
-- ============================================================

-- ============================================================
-- STEP 1: DATA PROFILING
-- ============================================================
select 
count(*) as total_customers,
sum(case when churn = 'Yes' then 1 else 0 end) as churned,
round(
	100.0 * sum(case when churn = 'Yes' then 1 else 0 end) / count(*), 1
) as churn_rate_pct 
from churn_playbook;


-- ============================================================
-- STEP 2: CHURN BY CUSTOMER SEGMENT
-- ============================================================

-- 2.1 Churn by Contract Type  ← BIGGEST driver
SELECT
    tenure_band,
COUNT(*) AS customers,
ROUND(
        100 * AVG(Churn = 'Yes'),
        1
    ) AS churn_rate_pct
FROM churn_playbook
GROUP BY tenure_band;

-- 2.3 Churn by Internet Service
SELECT
    InternetService,
    COUNT(*) AS customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1
    ) AS churn_rate_pct,
    ROUND(AVG(CAST(MonthlyCharges AS DECIMAL)), 2) AS avg_monthly_charge
FROM churn_playbook
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- 2.4 Churn by Payment Method
SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1
    ) AS churn_rate_pct
FROM churn_playbook
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- ============================================================
-- STEP 3: HIGH-VALUE CUSTOMER CHURN (Revenue at Risk)
-- ============================================================

-- 3.1 High-value churners (top 25% by MonthlyCharges)
SELECT
    'High Value (Monthly ≥ $89.85)' AS segment,
    COUNT(*) AS customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1
    ) AS churn_rate_pct,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN CAST(MonthlyCharges AS DECIMAL) ELSE 0 END), 0
    ) AS monthly_revenue_at_risk
FROM churn_playbook
WHERE CAST(MonthlyCharges AS DECIMAL) >= 89.85;

-- 3.2 Revenue lost by contract + internet combo
SELECT
    Contract,
    InternetService,
    COUNT(*) AS churned_customers,
    ROUND(SUM(CAST(MonthlyCharges AS DECIMAL)), 0) AS monthly_rev_lost
FROM churn_playbook
WHERE Churn = 'Yes'
GROUP BY Contract, InternetService
ORDER BY monthly_rev_lost DESC
LIMIT 10;

-- ============================================================
-- STEP 4: LEADING INDICATORS (FEATURE COMBINATIONS)
-- ============================================================

-- 4.1 No security/support services = danger zone
SELECT
    OnlineSecurity,
    TechSupport,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1
    ) AS churn_rate_pct
FROM churn_playbook
WHERE InternetService != 'No'
GROUP BY OnlineSecurity, TechSupport
ORDER BY churn_rate_pct DESC;


-- ============================================================
-- STEP 4: CHURN PLAYBOOK — CUSTOMER RISK SEGMENTS
-- ============================================================

-- 4.1 CRITICAL RISK: Month-to-month + New (≤6 months) + No add-ons
-- Action: Assign dedicated onboarding CSM, offer free security trial
SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    InternetService,
    OnlineSecurity,
    TechSupport,
    PaymentMethod,
    'CRITICAL - Immediate Outreach' AS playbook_action
FROM churn_playbook
WHERE Churn = 'No'
  AND Contract = 'Month-to-month'
  AND CAST(tenure AS SIGNED) <= 6
  AND OnlineSecurity = 'No'
  AND TechSupport = 'No'
ORDER BY CAST(MonthlyCharges AS DECIMAL) DESC
LIMIT 20;
 
 -- 4.2 HIGH RISK: Month-to-month + High-value + Electronic check
-- Action: Proactive upgrade call, offer annual contract discount
SELECT
    customerID,
    tenure,
    CAST(MonthlyCharges AS DECIMAL) AS monthly_charges,
    Contract,
    PaymentMethod,
    'HIGH - Upgrade Offer + Auto-pay Incentive' AS playbook_action
FROM churn_playbook
WHERE Churn = 'No'
  AND Contract = 'Month-to-month'
  AND CAST(MonthlyCharges AS DECIMAL) >= 70
  AND PaymentMethod = 'Electronic check'
ORDER BY monthly_charges DESC
LIMIT 20;

-- 4.3 MEDIUM RISK: Fiber customers paying high but no add-ons
-- Action: Bundle pitch — show security + TechSupport value
SELECT
    customerID,
    CAST(MonthlyCharges AS DECIMAL) AS monthly_charges,
    InternetService,
    OnlineSecurity,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    'MEDIUM - Bundle Pitch (Security + Support trial)' AS playbook_action
FROM churn_playbook
WHERE Churn = 'No'
  AND InternetService = 'Fiber optic'
  AND OnlineSecurity = 'No'
  AND TechSupport = 'No'
  AND CAST(MonthlyCharges AS DECIMAL) >= 80
ORDER BY monthly_charges DESC
LIMIT 20;

-- ============================================================
-- STEP 5: EXECUTIVE SUMMARY VIEW
-- ============================================================

SELECT
    -- Volume
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS total_churned,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 1) AS overall_churn_pct,
 
    -- Revenue at risk
    ROUND(SUM(CASE WHEN Churn = 'Yes'
              THEN CAST(MonthlyCharges AS DECIMAL) ELSE 0 END), 0) AS monthly_rev_lost,
 
    -- Biggest risk segments (counts)
    SUM(CASE WHEN Churn = 'Yes' AND Contract = 'Month-to-month' THEN 1 ELSE 0 END)     AS churned_m2m,
    SUM(CASE WHEN Churn = 'Yes' AND CAST(tenure AS SIGNED) <= 6 THEN 1 ELSE 0 END)    AS churned_new_customers,
    SUM(CASE WHEN Churn = 'Yes' AND InternetService = 'Fiber optic' THEN 1 ELSE 0 END) AS churned_fiber,
    SUM(CASE WHEN Churn = 'Yes' AND PaymentMethod = 'Electronic check' THEN 1 ELSE 0 END) AS churned_echeck
 
FROM churn_playbook;

-- ============================================================
-- STEP 6: ML RISK SEGMENT ANALYSIS
-- ============================================================

SELECT
    risk_tier,
    COUNT(*) AS customers,
    ROUND(AVG(churn_risk_score) * 100, 1) AS avg_risk_score,
    ROUND(SUM(MonthlyCharges), 0) AS revenue_at_risk
FROM churn_playbook
GROUP BY risk_tier
ORDER BY avg_risk_score DESC;


-- ============================================================
-- END OF ANALYSIS
-- ============================================================
