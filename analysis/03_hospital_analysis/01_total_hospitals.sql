
USE medical_insurance_analytics;

-- Purpose:
-- This query counts the total number of hospitals
-- registered in the insurance database.

SELECT
    COUNT(*) AS total_hospitals
FROM hospitals;
