
USE medical_insurance_analytics;

INSERT INTO claim_reviews
(claim_id, reviewer_name, review_date,
 risk_level, review_status, remarks)
VALUES
(1, 'Amit Sharma', '2025-01-15', 'Low', 'Cleared', 'Documents verified'),
(2, 'Priya Patil', '2025-01-20', 'Low', 'Cleared', 'Normal claim'),
(3, 'Rahul Verma', '2025-02-10', 'Medium', 'Cleared', 'Additional verification completed'),
(4, 'Sneha Joshi', '2025-02-15', 'High', 'Flagged', 'Document mismatch'),
(5, 'Rajesh More', '2025-02-25', 'Low', 'Cleared', 'Claim verified'),
(6, 'Neha Kulkarni', '2025-03-05', 'Medium', 'Pending', 'Waiting for documents'),
(7, 'Anil Deshmukh', '2025-03-15', 'Low', 'Cleared', 'Normal claim'),
(8, 'Pooja Pawar', '2025-03-20', 'Medium', 'Cleared', 'Medical records checked'),
(9, 'Karan Shah', '2025-04-05', 'High', 'Flagged', 'Unusually high claim amount'),
(10, 'Anjali Mehta', '2025-04-12', 'High', 'Flagged', 'Rejected documents'),
(11, 'Rohan Patil', '2025-04-20', 'Low', 'Cleared', 'Normal claim'),
(12, 'Kavita Joshi', '2025-05-05', 'Low', 'Cleared', 'Verified records'),
(13, 'Suresh More', '2025-05-15', 'High', 'Flagged', 'Further investigation required'),
(14, 'Snehal Desai', '2025-05-20', 'Low', 'Cleared', 'Normal claim'),
(15, 'Nitin Pawar', '2025-06-05', 'Medium', 'Cleared', 'Additional checks completed'),
(16, 'Asha Sharma', '2025-06-15', 'High', 'Flagged', 'Document inconsistency'),
(17, 'Vijay Kulkarni', '2025-06-25', 'Low', 'Cleared', 'Claim verified'),
(18, 'Riya Shah', '2025-07-05', 'Low', 'Cleared', 'Normal claim'),
(19, 'Mahesh Patil', '2025-07-15', 'Medium', 'Pending', 'Review in progress'),
(20, 'Swati More', '2025-07-25', 'Medium', 'Cleared', 'Medical records checked');

-- Verify reviews
SELECT COUNT(*) AS total_reviews
FROM claim_reviews;
