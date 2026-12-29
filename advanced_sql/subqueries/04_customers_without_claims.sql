
USE medical_insurance_analytics;

-- Purpose:
-- The subquery identifies customer IDs associated with claims.
-- The outer query displays customers whose IDs are not
-- present in that result.

SELECT
    customer_id,
    first_name,
    last_name,
    city,
    email
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT ip.customer_id
    FROM insurance_policies ip
    INNER JOIN claims c
        ON ip.policy_id = c.policy_id
)
ORDER BY customer_id;

