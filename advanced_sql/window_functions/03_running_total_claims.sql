
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates a running total of claim amounts
-- ordered by claim date.

SELECT
    claim_id,
    claim_date,
    claim_amount,
    SUM(claim_amount) OVER (
        ORDER BY claim_date, claim_id
    ) AS running_total
FROM claims;
