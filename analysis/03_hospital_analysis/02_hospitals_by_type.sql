
USE medical_insurance_analytics;

-- Purpose:
-- This query groups hospitals by hospital type.
-- It counts the number of hospitals in each category
-- and displays the largest category first.

SELECT
    hospital_type,
    COUNT(*) AS total_hospitals
FROM hospitals
GROUP BY hospital_type
ORDER BY total_hospitals DESC;
