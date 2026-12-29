
USE medical_insurance_analytics;

INSERT INTO claim_documents
(claim_id, document_type, submission_date, document_status)
VALUES
(1, 'Medical Bill', '2025-01-11', 'Verified'),
(1, 'Discharge Summary', '2025-01-12', 'Verified'),
(2, 'Prescription', '2025-01-16', 'Verified'),
(3, 'Medical Bill', '2025-02-06', 'Verified'),
(4, 'Diagnostic Report', '2025-02-13', 'Rejected'),
(5, 'Medical Bill', '2025-02-21', 'Verified'),
(6, 'Prescription', '2025-03-02', 'Submitted'),
(7, 'Medical Bill', '2025-03-11', 'Verified'),
(8, 'Discharge Summary', '2025-03-16', 'Verified'),
(9, 'Diagnostic Report', '2025-04-02', 'Submitted'),
(10, 'Medical Bill', '2025-04-09', 'Rejected'),
(11, 'Prescription', '2025-04-16', 'Verified'),
(12, 'Medical Bill', '2025-05-03', 'Verified'),
(13, 'Diagnostic Report', '2025-05-11', 'Submitted'),
(14, 'Medical Bill', '2025-05-19', 'Verified'),
(15, 'Discharge Summary', '2025-06-02', 'Verified'),
(16, 'Prescription', '2025-06-11', 'Rejected'),
(17, 'Medical Bill', '2025-06-21', 'Verified'),
(18, 'Diagnostic Report', '2025-07-02', 'Verified'),
(19, 'Medical Bill', '2025-07-11', 'Submitted'),
(20, 'Discharge Summary', '2025-07-21', 'Verified');

-- Verify documents
SELECT COUNT(*) AS total_documents
FROM claim_documents;
