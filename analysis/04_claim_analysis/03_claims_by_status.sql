
USE medical_insurance_analytics;

-- Purpose:
-- This query groups claims by their current status.
-- It calculates the number of claims and total claim
-- amount for each status.

SELECT
    claim_status,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount
FROM claims
GROUP BY claim_status
ORDER BY total_claims DESC;
