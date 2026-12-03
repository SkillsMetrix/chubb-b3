-- ============================================================
-- SecureLife Insurance Management System
-- MySQL starter database: 3 related tables + 10 sample rows each
-- Run this script in MySQL Workbench or the MySQL command line.
-- ============================================================

CREATE DATABASE IF NOT EXISTS insurance_db;
USE insurance_db;

-- Drop child tables first so the script can be re-run safely.
DROP TABLE IF EXISTS insurance_claims;
DROP TABLE IF EXISTS insurance_policies;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- 1. CUSTOMERS
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    registration_date DATE
);

-- ------------------------------------------------------------
-- 2. INSURANCE POLICIES
-- One customer can have multiple policies.
-- ------------------------------------------------------------
CREATE TABLE insurance_policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    policy_number VARCHAR(20) UNIQUE,
    policy_type VARCHAR(30),
    premium_amount DECIMAL(10,2),
    sum_insured DECIMAL(12,2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    CONSTRAINT fk_policy_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- ------------------------------------------------------------
-- 3. INSURANCE CLAIMS
-- One policy can have multiple claims.
-- ------------------------------------------------------------
CREATE TABLE insurance_claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_number VARCHAR(20) UNIQUE,
    claim_date DATE,
    claim_amount DECIMAL(10,2),
    claim_status VARCHAR(20),
    description VARCHAR(150),
    CONSTRAINT fk_claim_policy
        FOREIGN KEY (policy_id)
        REFERENCES insurance_policies(policy_id)
);

-- ------------------------------------------------------------
-- SAMPLE DATA: 10 CUSTOMERS
-- ------------------------------------------------------------
INSERT INTO customers
(first_name, last_name, email, phone, city, registration_date)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Pune', '2024-01-10'),
('Priya', 'Patil', 'priya@gmail.com', '9876543211', 'Mumbai', '2024-01-15'),
('Amit', 'Verma', 'amit@gmail.com', '9876543212', 'Delhi', '2024-02-05'),
('Sneha', 'Desai', 'sneha@gmail.com', '9876543213', 'Pune', '2024-02-12'),
('Vikas', 'Mehta', 'vikas@gmail.com', '9876543214', 'Nashik', '2024-03-01'),
('Neha', 'Kulkarni', 'neha@gmail.com', '9876543215', 'Mumbai', '2024-03-15'),
('Rohit', 'Joshi', 'rohit@gmail.com', '9876543216', 'Pune', '2024-04-10'),
('Anjali', 'Reddy', 'anjali@gmail.com', '9876543217', 'Hyderabad', '2024-04-20'),
('Karan', 'Singh', 'karan@gmail.com', '9876543218', 'Delhi', '2024-05-01'),
('Pooja', 'Nair', 'pooja@gmail.com', '9876543219', 'Bangalore', '2024-05-15');

-- ------------------------------------------------------------
-- SAMPLE DATA: 10 INSURANCE POLICIES
-- customer_id links each policy to a customer.
-- ------------------------------------------------------------
INSERT INTO insurance_policies
(customer_id, policy_number, policy_type, premium_amount,
 sum_insured, start_date, end_date, status)
VALUES
(1, 'POL1001', 'Health', 12000.00, 500000.00, '2024-01-10', '2025-01-09', 'Expired'),
(2, 'POL1002', 'Life', 18000.00, 2000000.00, '2024-02-01', '2027-01-31', 'Active'),
(3, 'POL1003', 'Motor', 8500.00, 400000.00, '2024-02-15', '2025-02-14', 'Expired'),
(4, 'POL1004', 'Health', 15000.00, 800000.00, '2024-03-01', '2027-02-28', 'Active'),
(5, 'POL1005', 'Life', 22000.00, 3000000.00, '2024-03-10', '2027-03-09', 'Active'),
(6, 'POL1006', 'Motor', 9500.00, 600000.00, '2024-04-01', '2027-03-31', 'Active'),
(7, 'POL1007', 'Health', 11000.00, 500000.00, '2024-04-15', '2027-04-14', 'Active'),
(8, 'POL1008', 'Life', 25000.00, 4000000.00, '2024-05-01', '2027-04-30', 'Active'),
(9, 'POL1009', 'Motor', 7500.00, 350000.00, '2024-05-10', '2025-05-09', 'Expired'),
(10, 'POL1010', 'Health', 14000.00, 700000.00, '2024-06-01', '2027-05-31', 'Active');

-- ------------------------------------------------------------
-- SAMPLE DATA: 10 INSURANCE CLAIMS
-- policy_id links each claim to an insurance policy.
-- ------------------------------------------------------------
INSERT INTO insurance_claims
(policy_id, claim_number, claim_date, claim_amount,
 claim_status, description)
VALUES
(1, 'CLM5001', '2024-06-10', 45000.00, 'Approved', 'Hospital admission'),
(2, 'CLM5002', '2024-07-15', 100000.00, 'Pending', 'Life insurance claim'),
(3, 'CLM5003', '2024-08-01', 75000.00, 'Approved', 'Vehicle accident'),
(4, 'CLM5004', '2024-08-12', 60000.00, 'Rejected', 'Incomplete documents'),
(5, 'CLM5005', '2024-09-05', 200000.00, 'Approved', 'Life insurance claim'),
(6, 'CLM5006', '2024-09-20', 35000.00, 'Pending', 'Vehicle damage'),
(7, 'CLM5007', '2024-10-10', 55000.00, 'Approved', 'Medical expenses'),
(8, 'CLM5008', '2024-11-01', 150000.00, 'Pending', 'Life insurance claim'),
(9, 'CLM5009', '2024-11-15', 40000.00, 'Rejected', 'Policy conditions not met'),
(10, 'CLM5010', '2024-12-01', 80000.00, 'Approved', 'Hospital expenses');


