
USE medical_insurance_analytics;

-- Purpose:
-- This CTE calculates total claims and claim amounts
-- for each hospital, then displays the results.

WITH hospital_summary AS (
    SELECT
        hospital_id,
        COUNT(*) AS total_claims,
        SUM(claim_amount) AS total_claim_amount,
        AVG(claim_amount) AS average_claim_amount
    FROM claims
    GROUP BY hospital_id
)

SELECT
    hospital_id,
    total_claims,
    total_claim_amount,
    ROUND(average_claim_amount, 2) AS average_claim_amount
FROM hospital_summary
ORDER BY total_claim_amount DESC;

