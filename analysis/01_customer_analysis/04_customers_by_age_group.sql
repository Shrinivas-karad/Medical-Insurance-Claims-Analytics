
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates customer age using date_of_birth.
-- It categorizes customers into different age groups
-- and counts the number of customers in each group.

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 25
            THEN 'Below 25'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 25 AND 35
            THEN '25-35'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 36 AND 50
            THEN '36-50'
        WHEN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) BETWEEN 51 AND 60
            THEN '51-60'
        ELSE 'Above 60'
    END AS age_group,

    COUNT(*) AS total_customers

FROM customers
GROUP BY age_group
ORDER BY total_customers DESC;
