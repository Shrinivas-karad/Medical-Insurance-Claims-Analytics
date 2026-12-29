
USE medical_insurance_analytics;

-- Purpose:
-- This query counts the total number of insurance
-- policies available in the insurance database.

SELECT
    COUNT(*) AS total_policies
FROM insurance_policies;
