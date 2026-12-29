
USE medical_insurance_analytics;

-- Purpose:
-- This query ranks claims separately within each hospital.
-- PARTITION BY restarts the ranking for every hospital.

SELECT
    claim_id,
    hospital_id,
    claim_amount,
    RANK() OVER (
        PARTITION BY hospital_id
        ORDER BY claim_amount DESC
    ) AS hospital_claim_rank
FROM claims;
