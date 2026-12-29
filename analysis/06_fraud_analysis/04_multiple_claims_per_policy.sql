
USE medical_insurance_analytics;

-- Purpose:
-- This query identifies policies associated with
-- more than one claim.
-- GROUP BY groups claims by policy_id.
-- HAVING filters policies with multiple claims.

SELECT
    policy_id,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount,
    AVG(claim_amount) AS average_claim_amount
FROM claims
GROUP BY policy_id
HAVING COUNT(*) > 1
ORDER BY total_claims DESC;
