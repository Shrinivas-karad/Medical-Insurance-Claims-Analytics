
USE medical_insurance_analytics;

-- Purpose:
-- This query counts policies according to their status.
-- It also calculates the percentage of each status
-- compared with the total number of policies.

SELECT
    policy_status,
    COUNT(*) AS total_policies,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM insurance_policies),
        2
    ) AS percentage
FROM insurance_policies
GROUP BY policy_status
ORDER BY total_policies DESC;
