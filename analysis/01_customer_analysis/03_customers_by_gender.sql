
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates the total number of customers
-- in each gender category and their percentage
-- of the overall customer base.


SELECT
    gender,
    COUNT(*) AS total_customers,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customers),
        2
    ) AS percentage
FROM customers
GROUP BY gender
ORDER BY total_customers DESC;
