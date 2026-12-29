
USE medical_insurance_analytics;

INSERT INTO claims
(policy_id, hospital_id, doctor_id, claim_date,
 claim_amount, diagnosis, claim_status)
VALUES
(1, 1, 1, '2025-01-10', 45000, 'Heart Disease', 'Approved'),
(2, 1, 2, '2025-01-15', 25000, 'Migraine', 'Settled'),
(3, 2, 3, '2025-02-05', 35000, 'Bone Fracture', 'Approved'),
(4, 2, 4, '2025-02-12', 12000, 'Skin Allergy', 'Rejected'),
(5, 3, 5, '2025-02-20', 18000, 'Fever', 'Settled'),
(6, 3, 6, '2025-03-01', 22000, 'Child Infection', 'Under Review'),
(7, 4, 7, '2025-03-10', 65000, 'Heart Disease', 'Approved'),
(8, 4, 8, '2025-03-15', 40000, 'Pregnancy Complication', 'Settled'),
(9, 5, 9, '2025-04-01', 55000, 'Neurological Disorder', 'Under Review'),
(10, 5, 10, '2025-04-08', 15000, 'Fever', 'Rejected'),
(11, 6, 11, '2025-04-15', 30000, 'Bone Fracture', 'Approved'),
(12, 6, 12, '2025-05-02', 20000, 'Child Infection', 'Settled'),
(13, 7, 13, '2025-05-10', 75000, 'Heart Disease', 'Under Review'),
(14, 7, 14, '2025-05-18', 10000, 'Skin Allergy', 'Approved'),
(15, 8, 15, '2025-06-01', 28000, 'Fever', 'Settled'),
(16, 8, 16, '2025-06-10', 32000, 'Gynecological Issue', 'Rejected'),
(17, 9, 17, '2025-06-20', 50000, 'Neurological Disorder', 'Approved'),
(18, 9, 18, '2025-07-01', 24000, 'Child Infection', 'Settled'),
(19, 10, 19, '2025-07-10', 38000, 'Bone Fracture', 'Under Review'),
(20, 10, 20, '2025-07-20', 60000, 'Heart Disease', 'Approved');

SELECT COUNT(*) AS total_claims
FROM claims;
