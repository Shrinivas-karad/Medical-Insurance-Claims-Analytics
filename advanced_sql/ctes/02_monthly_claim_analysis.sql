
USE medical_insurance_analytics;

-- Purpose:
-- This CTE calculates the number and total amount
-- of claims submitted in each month.

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(claim_date, '%Y-%m') AS claim_month,
        COUNT(*) AS total_claims,
        SUM(claim_amount) AS total_claim_amount
    FROM claims
    GROUP BY DATE_FORMAT(claim_date, '%Y-%m')
)

SELECT
    claim_month,
    total_claims,
    total_claim_amount
FROM monthly_summary
ORDER BY claim_month;

