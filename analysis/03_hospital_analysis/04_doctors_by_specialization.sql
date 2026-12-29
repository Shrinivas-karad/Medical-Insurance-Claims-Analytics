
USE medical_insurance_analytics;

-- Purpose:
-- This query groups doctors by their medical specialization.
-- It counts the doctors in each specialization
-- and sorts the results from highest to lowest.

SELECT
    specialization,
    COUNT(*) AS total_doctors
FROM doctors
GROUP BY specialization
ORDER BY total_doctors DESC;

