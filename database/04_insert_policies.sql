
USE medical_insurance_analytics;

INSERT INTO insurance_policies (
    customer_id,
    policy_type,
    premium,
    coverage_amount,
    start_date,
    end_date,
    policy_status
)
WITH RECURSIVE policy_numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM policy_numbers
    WHERE n < 700
),
policy_details AS (
    SELECT
        n,
        MOD(n - 1, 500) + 1 AS customer_id,

        CASE MOD(n, 4)
            WHEN 0 THEN 'Health'
            WHEN 1 THEN 'Family'
            WHEN 2 THEN 'Senior Citizen'
            ELSE 'Critical Illness'
        END AS policy_type,

        5000 + MOD(n * 350, 15000) AS premium,

        200000 + MOD(n * 50000, 1800000) AS coverage_amount,

        DATE_ADD(
            '2022-01-01',
            INTERVAL MOD(n * 17, 1500) DAY
        ) AS start_date,

        DATE_ADD(
            DATE_ADD('2022-01-01', INTERVAL MOD(n * 17, 1500) DAY),
            INTERVAL (1 + MOD(n, 3)) YEAR
        ) AS end_date

    FROM policy_numbers
)
SELECT
    customer_id,
    policy_type,
    premium,
    coverage_amount,
    start_date,
    end_date,

    CASE
        WHEN MOD(n, 17) = 0 THEN 'Cancelled'
        WHEN end_date < CURDATE() THEN 'Expired'
        ELSE 'Active'
    END AS policy_status

FROM policy_details;

-- Verify total policies
SELECT COUNT(*) AS total_policies
FROM insurance_policies;

-- Policies by type
SELECT
    policy_type,
    COUNT(*) AS total_policies
FROM insurance_policies
GROUP BY policy_type;

-- Policies by status
SELECT
    policy_status,
    COUNT(*) AS total_policies
FROM insurance_policies
GROUP BY policy_status;

-- Check customer relationships
SELECT *
FROM insurance_policies
LIMIT 10;
