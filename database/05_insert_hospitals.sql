
USE medical_insurance_analytics;

INSERT INTO hospitals
(hospital_name, city, hospital_type, contact_number)
VALUES
('Apollo Hospital', 'Mumbai', 'Private', '9876500001'),
('Fortis Hospital', 'Pune', 'Private', '9876500002'),
('Civil Hospital', 'Latur', 'Government', '9876500003'),
('Ruby Hall Clinic', 'Pune', 'Private', '9876500004'),
('Sahyadri Hospital', 'Nashik', 'Private', '9876500005'),
('Government Medical College', 'Nagpur', 'Government', '9876500006'),
('Care Hospital', 'Nagpur', 'Private', '9876500007'),
('District Hospital', 'Kolhapur', 'Government', '9876500008'),
('Lifeline Hospital', 'Solapur', 'Trust', '9876500009'),
('Sanjeevani Hospital', 'Latur', 'Private', '9876500010');

-- Verify hospitals
SELECT * FROM hospitals;

SELECT COUNT(*) AS total_hospitals
FROM hospitals;
