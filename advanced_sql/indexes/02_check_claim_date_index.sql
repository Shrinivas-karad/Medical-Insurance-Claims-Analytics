
USE medical_insurance_analytics;

-- Purpose:
-- EXPLAIN shows how MySQL plans to execute a query
-- and whether it uses the claim_date index.

EXPLAIN
SELECT *
FROM claims
WHERE claim_date = '2025-03-15';
