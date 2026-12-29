
USE medical_insurance_analytics;

-- Purpose:
-- This query extracts the registration year of each customer.
-- It groups customers by registration year and counts
-- how many customers registered in each year.

SELECT
    YEAR(registration_date) AS registration_year,
    COUNT(*) AS total_customers
FROM customers
GROUP BY YEAR(registration_date)
ORDER BY registration_year;

