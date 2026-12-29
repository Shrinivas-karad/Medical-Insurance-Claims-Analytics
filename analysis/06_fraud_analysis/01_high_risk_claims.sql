
USE medical_insurance_analytics;

-- Purpose:
-- This query identifies claims marked as High Risk
-- by reviewers and displays their claim details.
-- It joins claims with claim_reviews using claim_id.

SELECT
    c.claim_id,
    c.policy_id,
    c.claim_amount,
    c.diagnosis,
    c.claim_status,
    cr.reviewer_name,
    cr.risk_level,
    cr.review_status
FROM claims c
INNER JOIN claim_reviews cr
    ON c.claim_id = cr.claim_id
WHERE cr.risk_level = 'High'
ORDER BY c.claim_amount DESC;
