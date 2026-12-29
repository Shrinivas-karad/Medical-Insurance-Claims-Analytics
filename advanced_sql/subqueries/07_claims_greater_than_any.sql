
USE medical_insurance_analytics;

-- Purpose:
-- This query finds claims whose amount is greater
-- than at least one claim amount submitted at Apollo Hospital.
-- ANY requires the condition to match at least one value.

SELECT
    claim_id,
    hospital_id,
    claim_amount
FROM claims
WHERE claim_amount > ANY (
    SELECT claim_amount
    FROM claims
    WHERE hospital_id = 1
)
ORDER BY claim_amount DESC;

