
USE medical_insurance_analytics;

-- Purpose:
-- This query displays the 10 insurance policies
-- with the highest coverage amounts.
-- It also shows the policy type, premium and status.

SELECT
    policy_id,
    customer_id,
    policy_type,
    premium,
    coverage_amount,
    policy_status
FROM insurance_policies
ORDER BY coverage_amount DESC
LIMIT 10;
