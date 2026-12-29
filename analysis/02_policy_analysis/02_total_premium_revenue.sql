
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates the total premium amount
-- across all insurance policies.

SELECT
    SUM(premium) AS total_premium_revenue
FROM insurance_policies;
