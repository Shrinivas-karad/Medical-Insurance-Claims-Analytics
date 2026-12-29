
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates the average amount requested
-- across all insurance claims.

SELECT
    ROUND(AVG(claim_amount), 2) AS average_claim_amount
FROM claims;
