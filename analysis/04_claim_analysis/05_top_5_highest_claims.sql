
USE medical_insurance_analytics;

-- Purpose:
-- This query identifies the five claims with the
-- highest claim amounts and displays their status,
-- hospital ID and claim date.

SELECT
    claim_id,
    hospital_id,
    claim_date,
    claim_amount,
    claim_status
FROM claims
ORDER BY claim_amount DESC
LIMIT 5;
