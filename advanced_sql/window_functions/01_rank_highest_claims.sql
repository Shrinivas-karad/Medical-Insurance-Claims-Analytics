
USE medical_insurance_analytics;

-- Purpose:
-- This query ranks claims from highest to lowest amount.
-- RANK() assigns a ranking to each claim.

SELECT
    claim_id,
    hospital_id,
    claim_amount,
    RANK() OVER (
        ORDER BY claim_amount DESC
    ) AS claim_rank
FROM claims;
