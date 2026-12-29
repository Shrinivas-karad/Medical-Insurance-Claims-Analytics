# Medical Insurance & Claims Fraud Analytics

A SQL-based data analytics project built using **MySQL 8.0** to analyse medical insurance customers, policies, hospitals, claims, payments, and potential fraud indicators.

## Project Overview

This project focuses on analysing medical insurance operations using SQL. It explores customer demographics, policy performance, hospital activity, claim trends, payment transactions, and suspicious claim patterns.

The project also demonstrates practical and advanced SQL concepts used in data analytics.

## Technologies Used

- MySQL 8.0
- MySQL Workbench
- SQL
- Git & GitHub

## Database Structure

The project contains 8 relational tables:

| Table | Description |
|---|---|
| customers | Customer information |
| insurance_policies | Insurance policy details |
| hospitals | Hospital information |
| doctors | Doctor information |
| claims | Insurance claim records |
| claim_payments | Payment transactions |
| claim_documents | Claim document verification |
| claim_reviews | Claim risk assessments |

## Entity Relationship Diagram

```mermaid
erDiagram
    customers ||--o{ insurance_policies : owns
    insurance_policies ||--o{ claims : receives
    hospitals ||--o{ doctors : employs
    hospitals ||--o{ claims : handles
    doctors ||--o{ claims : treats
    claims ||--o{ claim_payments : has
    claims ||--o{ claim_documents : requires
    claims ||--o{ claim_reviews : receives
```

## Analysis Modules

### 1. Customer Analysis
- Total customer count
- Customers by city and gender
- Age-group analysis
- Registration-year analysis

### 2. Policy Analysis
- Total policies
- Premium revenue
- Average premium by policy type
- Policy status analysis
- Highest coverage policies

### 3. Hospital Analysis
- Total hospitals
- Hospitals by type and city
- Doctors by specialization

### 4. Claim Analysis
- Total claims
- Total claim amount
- Claims by status
- Average claim amount
- Highest-value claims

### 5. Payment Analysis
- Total payments
- Completed payment amount
- Payments by method
- Payments by status
- Payment and claim details

### 6. Fraud Analysis
- High-risk claims
- Claims with rejected documents
- Claims above average amount
- Multiple claims under the same policy
- Claims exceeding policy coverage

*Fraud indicators identify patterns requiring further investigation; they do not establish fraud.*

## Advanced SQL Concepts

- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Views
- Indexes
- Stored Procedures
- Transactions (COMMIT and ROLLBACK)

## Project Folder Structure

```text
Medical-Insurance-Claims-Analytics/
│
├── README.md
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_insert_customers.sql
│   ├── 04_insert_policies.sql
│   ├── 05_insert_hospitals.sql
│   ├── 06_insert_doctors.sql
│   ├── 07_insert_claims.sql
│   ├── 08_insert_claim_payments.sql
│   ├── 09_insert_claim_documents.sql
│   ├── 10_insert_claim_reviews.sql
│   └── validation scripts
│
├── analysis/
│   ├── 01_customer_analysis/
│   ├── 02_policy_analysis/
│   ├── 03_hospital_analysis/
│   ├── 04_claim_analysis/
│   ├── 05_payment_analysis/
│   └── 06_fraud_analysis/
│
└── advanced_sql/
    ├── subqueries/
    ├── ctes/
    ├── window_functions/
    ├── views/
    ├── indexes/
    ├── stored_procedures/
    └── transactions/
```

## How to Run the Project

1. Install MySQL 8.0 and MySQL Workbench.
2. Clone this repository:

```bash
git clone https://github.com/Shrinivas-karad/Medical-Insurance-Claims-Analytics.git
```

3. Open MySQL Workbench and connect to your MySQL server.
4. Execute the SQL scripts inside the `database` folder in numerical order.
5. Execute the analysis scripts to explore the database.
6. Execute the advanced SQL scripts to practise advanced SQL concepts.

## Sample Dataset

The project uses sample data, including:

- 500 customers
- 700 insurance policies
- 10 hospitals
- 20 doctors
- 20 claims
- 17 payment records
- 21 claim documents
- 20 claim reviews

## Project Objectives

- Develop practical SQL querying skills.
- Analyse insurance customer and policy data.
- Understand claim and payment performance.
- Identify unusual claim patterns.
- Apply advanced SQL concepts to real-world business scenarios.

## Author

**Shrinivas Karad**

- GitHub: https://github.com/Shrinivas-karad
- LinkedIn: https://www.linkedin.com/in/shrinivas-karad-00787a266

## Disclaimer

This project uses sample data for educational and portfolio purposes. The fraud analysis identifies potential risk indicators only and should not be treated as a confirmed fraud detection system.