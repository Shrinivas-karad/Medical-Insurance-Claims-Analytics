
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates the total claim amount
-- across all records in the claims table.

SELECT
    SUM(claim_amount) AS total_claim_amount
FROM claims;

