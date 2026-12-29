
USE medical_insurance_analytics;

-- Purpose:
-- This query checks whether all 8 project tables exist.

SHOW TABLES;

-- Purpose:
-- This query checks the total number of records
-- stored in each main project table.

SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'insurance_policies', COUNT(*) FROM insurance_policies
UNION ALL
SELECT 'hospitals', COUNT(*) FROM hospitals
UNION ALL
SELECT 'doctors', COUNT(*) FROM doctors
UNION ALL
SELECT 'claims', COUNT(*) FROM claims
UNION ALL
SELECT 'claim_payments', COUNT(*) FROM claim_payments
UNION ALL
SELECT 'claim_documents', COUNT(*) FROM claim_documents
UNION ALL
SELECT 'claim_reviews', COUNT(*) FROM claim_reviews;
