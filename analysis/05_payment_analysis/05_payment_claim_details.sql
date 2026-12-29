
USE medical_insurance_analytics;

-- Purpose:
-- This query combines payment information with claim
-- information using INNER JOIN.
-- It displays the payment amount, payment status,
-- claim amount, and claim status for each payment.

SELECT
    cp.payment_id,
    cp.claim_id,
    cp.payment_amount,
    cp.payment_method,
    cp.payment_status,
    c.claim_amount,
    c.claim_status
FROM claim_payments cp
INNER JOIN claims c
    ON cp.claim_id = c.claim_id
ORDER BY cp.payment_date DESC;

