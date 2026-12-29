
USE medical_insurance_analytics;

-- Purpose:
-- This CTE identifies high-risk claims and summarizes
-- their count and total claim amount.

WITH high_risk_claims AS (
    SELECT
        c.claim_id,
        c.claim_amount,
        cr.risk_level
    FROM claims c
    INNER JOIN claim_reviews cr
        ON c.claim_id = cr.claim_id
    WHERE cr.risk_level = 'High'
)

SELECT
    risk_level,
    COUNT(*) AS total_claims,
    SUM(claim_amount) AS total_claim_amount
FROM high_risk_claims
GROUP BY risk_level;

