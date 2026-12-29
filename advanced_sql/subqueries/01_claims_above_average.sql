
USE medical_insurance_analytics;

-- Purpose:
-- The inner query calculates the average claim amount.
-- The outer query displays claims greater than that average.
-- This demonstrates how a subquery works.

SELECT
    claim_id,
    policy_id,
    claim_amount,
    claim_status
FROM claims
WHERE claim_amount > (
    SELECT AVG(claim_amount)
    FROM claims
)
ORDER BY claim_amount DESC;

