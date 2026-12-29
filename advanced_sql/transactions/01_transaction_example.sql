
USE medical_insurance_analytics;

-- Purpose:
-- This transaction demonstrates how to update a payment
-- and permanently save the change using COMMIT.
-- ROLLBACK can undo changes before they are committed.

START TRANSACTION;

UPDATE claim_payments
SET payment_status = 'Completed'
WHERE payment_id = 1
  AND payment_status = 'Pending';

-- Check the updated record before committing.
SELECT *
FROM claim_payments
WHERE payment_id = 1;

-- Save the transaction permanently.
COMMIT;
