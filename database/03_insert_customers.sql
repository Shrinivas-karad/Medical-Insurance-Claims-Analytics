
USE medical_insurance_analytics;

INSERT INTO customers (
    first_name,
    last_name,
    date_of_birth,
    gender,
    phone,
    email,
    city,
    registration_date
)
WITH RECURSIVE customer_numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM customer_numbers
    WHERE n < 500
)
SELECT
    CASE MOD(n, 10)
        WHEN 0 THEN 'Rahul'
        WHEN 1 THEN 'Amit'
        WHEN 2 THEN 'Sneha'
        WHEN 3 THEN 'Priya'
        WHEN 4 THEN 'Rohan'
        WHEN 5 THEN 'Neha'
        WHEN 6 THEN 'Akash'
        WHEN 7 THEN 'Pooja'
        WHEN 8 THEN 'Karan'
        ELSE 'Anjali'
    END AS first_name,

    CASE MOD(n, 8)
        WHEN 0 THEN 'Patil'
        WHEN 1 THEN 'Sharma'
        WHEN 2 THEN 'Verma'
        WHEN 3 THEN 'Deshmukh'
        WHEN 4 THEN 'Kulkarni'
        WHEN 5 THEN 'Joshi'
        WHEN 6 THEN 'More'
        ELSE 'Pawar'
    END AS last_name,

    DATE_ADD('1975-01-01', INTERVAL MOD(n * 37, 15000) DAY),

    CASE MOD(n, 3)
        WHEN 0 THEN 'Male'
        WHEN 1 THEN 'Female'
        ELSE 'Other'
    END,

    CONCAT('+91', LPAD(9000000000 + n, 10, '0')),

    CONCAT('customer', LPAD(n, 3, '0'), '@example.com'),

    CASE MOD(n, 10)
        WHEN 0 THEN 'Mumbai'
        WHEN 1 THEN 'Pune'
        WHEN 2 THEN 'Latur'
        WHEN 3 THEN 'Nashik'
        WHEN 4 THEN 'Nagpur'
        WHEN 5 THEN 'Kolhapur'
        WHEN 6 THEN 'Aurangabad'
        WHEN 7 THEN 'Solapur'
        WHEN 8 THEN 'Thane'
        ELSE 'Satara'
    END,

    DATE_ADD('2021-01-01', INTERVAL MOD(n * 13, 1800) DAY)

FROM customer_numbers;

-- Verify inserted records
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT *
FROM customers
LIMIT 10;
