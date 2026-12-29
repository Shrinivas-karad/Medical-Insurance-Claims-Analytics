
USE medical_insurance_analytics;

-- Purpose:
-- This query retrieves claim information from
-- the previously created vw_claim_summary view.

SELECT *
FROM vw_claim_summary
ORDER BY claim_amount DESC;
