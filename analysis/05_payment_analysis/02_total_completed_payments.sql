
USE medical_insurance_analytics;

-- Purpose:
-- This query calculates the total payment amount
-- for successfully completed transactions only.
-- Pending and Failed payments are excluded.

SELECT
    SUM(payment_amount) AS total_completed_amount
FROM claim_payments
WHERE payment_status = 'Completed';
