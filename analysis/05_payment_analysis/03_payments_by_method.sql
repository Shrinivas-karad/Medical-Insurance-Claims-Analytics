
USE medical_insurance_analytics;

-- Purpose:
-- This query groups payment records by payment method.
-- It calculates the number of transactions and total
-- payment amount for each method.

SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(payment_amount) AS total_payment_amount
FROM claim_payments
GROUP BY payment_method
ORDER BY total_transactions DESC;
