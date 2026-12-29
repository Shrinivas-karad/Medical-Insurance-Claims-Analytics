
USE medical_insurance_analytics;

-- Purpose:
-- This stored procedure retrieves claims
-- based on the status provided as input.

DELIMITER //

CREATE PROCEDURE GetClaimsByStatus(
    IN p_status VARCHAR(30)
)
BEGIN
    SELECT
        claim_id,
        policy_id,
        claim_amount,
        claim_date,
        claim_status
    FROM claims
    WHERE claim_status = p_status;
END //

DELIMITER ;

-- Execute the stored procedure for Approved claims.
CALL GetClaimsByStatus('Approved');

