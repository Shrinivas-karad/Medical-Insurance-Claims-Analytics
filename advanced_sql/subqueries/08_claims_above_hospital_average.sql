
USE medical_insurance_analytics;

-- Purpose:
-- This query finds claims whose amount is greater
-- than the average claim amount of their own hospital.
-- The subquery uses the outer query's hospital_id.

SELECT
    claim_id,
    hospital_id,
    claim_amount
FROM claims c1
WHERE claim_amount > (
    SELECT AVG(claim_amount)
    FROM claims c2
    WHERE c2.hospital_id = c1.hospital_id
)
ORDER BY hospital_id, claim_amount DESC;
