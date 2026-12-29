
USE medical_insurance_analytics;

-- Purpose:
-- This query finds customers who have at least one claim.
-- EXISTS checks whether the subquery returns any matching row.

SELECT
    customer_id,
    first_name,
    last_name,
    city
FROM customers cu
WHERE EXISTS (
    SELECT 1
    FROM insurance_policies ip
    INNER JOIN claims c
        ON ip.policy_id = c.policy_id
    WHERE ip.customer_id = cu.customer_id
);

