
-- =====================================================
-- Project: Medical Insurance & Claims Fraud Analytics
-- Phase 2: Create Database Tables
-- MySQL 8.0
-- =====================================================

USE medical_insurance_analytics;

-- 1. CUSTOMERS
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL
);

-- 2. INSURANCE POLICIES
CREATE TABLE insurance_policies (
    policy_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    policy_type ENUM('Health', 'Family', 'Senior Citizen', 'Critical Illness') NOT NULL,
    premium DECIMAL(12,2) NOT NULL,
    coverage_amount DECIMAL(14,2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    policy_status ENUM('Active', 'Expired', 'Cancelled') DEFAULT 'Active',

    CONSTRAINT fk_policy_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT chk_policy_premium CHECK (premium > 0),
    CONSTRAINT chk_policy_coverage CHECK (coverage_amount > 0),
    CONSTRAINT chk_policy_dates CHECK (end_date > start_date)
);

-- 3. HOSPITALS
CREATE TABLE hospitals (
    hospital_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    hospital_type ENUM('Government', 'Private', 'Trust') NOT NULL,
    contact_number VARCHAR(15)
);

-- 4. DOCTORS
CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_id INT NOT NULL,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,

    CONSTRAINT fk_doctor_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(hospital_id)
);

-- 5. CLAIMS
CREATE TABLE claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    policy_id INT NOT NULL,
    hospital_id INT NOT NULL,
    doctor_id INT NOT NULL,
    claim_date DATE NOT NULL,
    claim_amount DECIMAL(14,2) NOT NULL,
    diagnosis VARCHAR(150) NOT NULL,
    claim_status ENUM(
        'Submitted',
        'Under Review',
        'Approved',
        'Rejected',
        'Settled'
    ) DEFAULT 'Submitted',

    CONSTRAINT fk_claim_policy
        FOREIGN KEY (policy_id)
        REFERENCES insurance_policies(policy_id),

    CONSTRAINT fk_claim_hospital
        FOREIGN KEY (hospital_id)
        REFERENCES hospitals(hospital_id),

    CONSTRAINT fk_claim_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id),

    CONSTRAINT chk_claim_amount CHECK (claim_amount > 0)
);

-- 6. CLAIM PAYMENTS
CREATE TABLE claim_payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT NOT NULL,
    payment_amount DECIMAL(14,2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method ENUM('Bank Transfer', 'Cheque', 'UPI') NOT NULL,
    payment_status ENUM('Pending', 'Completed', 'Failed') DEFAULT 'Pending',

    CONSTRAINT fk_payment_claim
        FOREIGN KEY (claim_id)
        REFERENCES claims(claim_id),

    CONSTRAINT chk_payment_amount CHECK (payment_amount > 0)
);

-- 7. CLAIM DOCUMENTS
CREATE TABLE claim_documents (
    document_id INT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT NOT NULL,
    document_type VARCHAR(100) NOT NULL,
    submission_date DATE NOT NULL,
    document_status ENUM('Submitted', 'Verified', 'Rejected') DEFAULT 'Submitted',

    CONSTRAINT fk_document_claim
        FOREIGN KEY (claim_id)
        REFERENCES claims(claim_id)
);

-- 8. CLAIM REVIEWS
CREATE TABLE claim_reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT NOT NULL,
    reviewer_name VARCHAR(100) NOT NULL,
    review_date DATE NOT NULL,
    risk_level ENUM('Low', 'Medium', 'High') NOT NULL,
    review_status ENUM('Pending', 'Cleared', 'Flagged') DEFAULT 'Pending',
    remarks VARCHAR(255),

    CONSTRAINT fk_review_claim
        FOREIGN KEY (claim_id)
        REFERENCES claims(claim_id)
);

-- Verify all tables
SHOW TABLES;
