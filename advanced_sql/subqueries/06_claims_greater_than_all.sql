
USE medical_insurance_analytics;

-- Purpose:
-- This query finds claims whose amount is greater
-- than every claim amount submitted at Apollo Hospital.
-- ALL compares the claim amount with every value
-- returned by the subquery.

SELECT
    claim_id,
    hospital_id,
    claim_amount
FROM claims
WHERE claim_amount > ALL (
    SELECT claim_amount
    FROM claims
    WHERE hospital_id = 1
)
ORDER BY claim_amount DESC;

