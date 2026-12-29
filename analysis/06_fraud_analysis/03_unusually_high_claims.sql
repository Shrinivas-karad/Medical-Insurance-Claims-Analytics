
USE medical_insurance_analytics;

-- Purpose:
-- This query identifies claims whose amount is greater
-- than the average amount of all claims.
-- A subquery calculates the average claim amount.

SELECT
    claim_id,
    policy_id,
    claim_amount,
    diagnosis,
    claim_status
FROM claims
WHERE claim_amount > (
    SELECT AVG(claim_amount)
    FROM claims
)
ORDER BY claim_amount DESC;
