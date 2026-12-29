
USE medical_insurance_analytics;

-- Purpose:
-- This query counts the total number of insurance claims
-- recorded in the claims table.

SELECT
    COUNT(*) AS total_claims
FROM claims;

