
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates the average premium for each
-- policy type and displays only policy types whose
-- average premium is greater than the overall average.
-- The subquery calculates the overall average premium.

SELECT
    policy_type,
    ROUND(AVG(premium), 2) AS average_premium
FROM insurance_policies
GROUP BY policy_type
HAVING AVG(premium) > (
    SELECT AVG(premium)
    FROM insurance_policies
)
ORDER BY average_premium DESC;
