
USE medical_insurance_analytics;

-- Purpose:
-- This query counts the total number of payment
-- records stored in the claim_payments table.

SELECT
    COUNT(*) AS total_payments
FROM claim_payments;
