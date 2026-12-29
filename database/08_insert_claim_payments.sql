
USE medical_insurance_analytics;

INSERT INTO claim_payments
(claim_id, payment_amount, payment_date,
 payment_method, payment_status)
VALUES
(1, 45000, '2025-01-20', 'Bank Transfer', 'Completed'),
(2, 25000, '2025-01-25', 'UPI', 'Completed'),
(3, 35000, '2025-02-15', 'Cheque', 'Completed'),
(5, 18000, '2025-03-01', 'Bank Transfer', 'Completed'),
(6, 10000, '2025-03-10', 'UPI', 'Pending'),
(7, 65000, '2025-03-20', 'Bank Transfer', 'Completed'),
(8, 40000, '2025-03-25', 'Cheque', 'Completed'),
(9, 20000, '2025-04-10', 'UPI', 'Pending'),
(11, 30000, '2025-04-20', 'Bank Transfer', 'Completed'),
(12, 20000, '2025-05-10', 'UPI', 'Completed'),
(13, 25000, '2025-05-20', 'Bank Transfer', 'Pending'),
(14, 10000, '2025-05-25', 'Cheque', 'Completed'),
(15, 28000, '2025-06-10', 'UPI', 'Completed'),
(17, 50000, '2025-06-30', 'Bank Transfer', 'Completed'),
(18, 24000, '2025-07-10', 'Cheque', 'Completed'),
(19, 15000, '2025-07-20', 'UPI', 'Failed'),
(20, 60000, '2025-07-30', 'Bank Transfer', 'Completed');

-- Verify payments
SELECT COUNT(*) AS total_payments
FROM claim_payments;

SELECT *
FROM claim_payments;


SELECT
    SUM(payment_amount) AS total_completed_payments
FROM claim_payments
WHERE payment_status = 'Completed';