
USE medical_insurance_analytics;

-- Purpose:
-- The subquery finds customer IDs associated with claims.
-- The outer query displays customer details for those IDs.
-- IN checks whether a customer ID exists in the subquery result.

SELECT
    customer_id,
    first_name,
    last_name,
    city,
    email
FROM customers
WHERE customer_id IN (
    SELECT DISTINCT ip.customer_id
    FROM insurance_policies ip
    INNER JOIN claims c
        ON ip.policy_id = c.policy_id
)
ORDER BY customer_id;
