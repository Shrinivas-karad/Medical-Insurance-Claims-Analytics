
USE medical_insurance_analytics;

INSERT INTO doctors
(hospital_id, doctor_name, specialization)
VALUES
(1, 'Dr. Amit Sharma', 'Cardiology'),
(1, 'Dr. Priya Patil', 'Neurology'),
(2, 'Dr. Rahul Verma', 'Orthopedics'),
(2, 'Dr. Sneha Joshi', 'Dermatology'),
(3, 'Dr. Rajesh More', 'General Medicine'),
(3, 'Dr. Neha Kulkarni', 'Pediatrics'),
(4, 'Dr. Anil Deshmukh', 'Cardiology'),
(4, 'Dr. Pooja Pawar', 'Gynecology'),
(5, 'Dr. Karan Shah', 'Neurology'),
(5, 'Dr. Anjali Mehta', 'General Medicine'),
(6, 'Dr. Rohan Patil', 'Orthopedics'),
(6, 'Dr. Kavita Joshi', 'Pediatrics'),
(7, 'Dr. Suresh More', 'Cardiology'),
(7, 'Dr. Snehal Desai', 'Dermatology'),
(8, 'Dr. Nitin Pawar', 'General Medicine'),
(8, 'Dr. Asha Sharma', 'Gynecology'),
(9, 'Dr. Vijay Kulkarni', 'Neurology'),
(9, 'Dr. Riya Shah', 'Pediatrics'),
(10, 'Dr. Mahesh Patil', 'Orthopedics'),
(10, 'Dr. Swati More', 'Cardiology');

-- Verify doctors
SELECT * FROM doctors;

SELECT COUNT(*) AS total_doctors
FROM doctors;
