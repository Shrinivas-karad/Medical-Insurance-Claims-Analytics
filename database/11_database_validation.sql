
USE medical_insurance_analytics;

SELECT 'Customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'Policies', COUNT(*) FROM insurance_policies
UNION ALL
SELECT 'Hospitals', COUNT(*) FROM hospitals
UNION ALL
SELECT 'Doctors', COUNT(*) FROM doctors
UNION ALL
SELECT 'Claims', COUNT(*) FROM claims
UNION ALL
SELECT 'Payments', COUNT(*) FROM claim_payments
UNION ALL
SELECT 'Documents', COUNT(*) FROM claim_documents
UNION ALL
SELECT 'Reviews', COUNT(*) FROM claim_reviews;




SELECT
    c.claim_id,
    cu.first_name,
    cu.last_name,
    p.policy_type,
    h.hospital_name,
    d.doctor_name,
    c.claim_amount,
    c.claim_status
FROM claims c
INNER JOIN insurance_policies p
    ON c.policy_id = p.policy_id
INNER JOIN customers cu
    ON p.customer_id = cu.customer_id
INNER JOIN hospitals h
    ON c.hospital_id = h.hospital_id
INNER JOIN doctors d
    ON c.doctor_id = d.doctor_id;
