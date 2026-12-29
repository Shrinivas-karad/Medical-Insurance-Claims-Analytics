
USE medical_insurance_analytics;

-- Purpose:
-- This view combines claim, policy, and hospital details
-- for reusable claim analysis.

CREATE OR REPLACE VIEW vw_claim_summary AS
SELECT
    c.claim_id,
    c.policy_id,
    h.hospital_name,
    c.claim_date,
    c.claim_amount,
    c.claim_status
FROM claims c
INNER JOIN hospitals h
    ON c.hospital_id = h.hospital_id;
