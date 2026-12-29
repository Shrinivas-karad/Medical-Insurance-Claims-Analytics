
USE medical_insurance_analytics;

-- Purpose:
-- This index helps MySQL find claims by claim_date
-- more efficiently when filtering or sorting by date.

CREATE INDEX idx_claim_date
ON claims(claim_date);
