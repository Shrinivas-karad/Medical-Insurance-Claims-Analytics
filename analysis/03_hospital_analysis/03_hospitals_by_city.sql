
USE medical_insurance_analytics;

-- Purpose:
-- This query groups hospitals by city.
-- It counts the number of hospitals in each city
-- and sorts the results from highest to lowest.

SELECT
    city,
    COUNT(*) AS total_hospitals
FROM hospitals
GROUP BY city
ORDER BY total_hospitals DESC;

