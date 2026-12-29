
USE medical_insurance_analytics;

-- Purpose:
-- This query groups payments by their payment status.
-- It counts transactions and calculates the total
-- payment amount for each status.

SELECT
    payment_status,
    COUNT(*) AS total_payments,
    SUM(payment_amount) AS total_payment_amount
FROM claim_payments
GROUP BY payment_status
ORDER BY total_payments DESC;
