
USE medical_insurance_analytics;

-- Purpose:
-- This query identifies claims whose claim amount
-- exceeds the coverage amount of their insurance policy.
-- It joins claims with insurance_policies using policy_id.

SELECT
    c.claim_id,
    c.policy_id,
    c.claim_amount,
    p.coverage_amount,
    c.claim_status,
    (c.claim_amount - p.coverage_amount) AS excess_amount
FROM claims c
INNER JOIN insurance_policies p
    ON c.policy_id = p.policy_id
WHERE c.claim_amount > p.coverage_amount
ORDER BY excess_amount DESC;
