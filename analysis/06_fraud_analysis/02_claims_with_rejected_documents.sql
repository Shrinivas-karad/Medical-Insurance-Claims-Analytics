
USE medical_insurance_analytics;

-- Purpose:
-- This query identifies claims that have at least
-- one rejected document.
-- It joins claims with claim_documents.

SELECT
    c.claim_id,
    c.policy_id,
    c.claim_amount,
    c.claim_status,
    cd.document_type,
    cd.document_status,
    cd.submission_date
FROM claims c
INNER JOIN claim_documents cd
    ON c.claim_id = cd.claim_id
WHERE cd.document_status = 'Rejected'
ORDER BY cd.submission_date DESC;

