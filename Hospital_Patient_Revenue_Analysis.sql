-- ==========================================
-- PROJECT 3: HOSPITAL PATIENT & REVENUE ANALYSIS
-- Database: hospital_analytics
-- ==========================================

-- SECTION 1: DATABASE AND TABLE CREATION
CREATE DATABASE IF NOT EXISTS hospital_analytics;
USE hospital_analytics;
SELECT DATABASE();
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT,
    experience_years INT,
    specialization VARCHAR(100),
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    city VARCHAR(100),
    insurance_type VARCHAR(100)
);
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE,
    appointment_time TIME,
    appointment_type VARCHAR(50),
    status VARCHAR(30),
    wait_time_minutes INT,
    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);
CREATE TABLE admissions (
    admission_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    admission_date DATE,
    discharge_date DATE,
    admission_type VARCHAR(50),
    room_type VARCHAR(50),
    length_of_stay INT,
    discharge_status VARCHAR(50),
    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id)
);
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    admission_id INT NOT NULL,
    treatment_date DATE,
    treatment_type VARCHAR(100),
    treatment_name VARCHAR(100),
    treatment_cost DECIMAL(12,2),
    FOREIGN KEY (admission_id)
        REFERENCES admissions(admission_id)
);
CREATE TABLE billing (
    admission_id INT PRIMARY KEY,
    treatment_charges DECIMAL(12,2),
    room_charges DECIMAL(12,2),
    doctor_charges DECIMAL(12,2),
    total_bill DECIMAL(12,2),
    insurance_covered DECIMAL(12,2),
    patient_payment DECIMAL(12,2),
    payment_status VARCHAR(30),
    FOREIGN KEY (admission_id)
        REFERENCES admissions(admission_id)
);

-- SECTION 2: DATA VALIDATION
-- 1. Display all tables
SHOW TABLES;
-- 2. Verify table structures
DESCRIBE departments;
DESCRIBE doctors;
DESCRIBE patients;
DESCRIBE appointments;
DESCRIBE admissions;
DESCRIBE treatments;
DESCRIBE billing;
-- 3. Verify record counts
SELECT 'departments' AS table_name, COUNT(*) AS total_records FROM departments
UNION ALL
SELECT 'doctors', COUNT(*) FROM doctors
UNION ALL
SELECT 'patients', COUNT(*) FROM patients
UNION ALL
SELECT 'appointments', COUNT(*) FROM appointments
UNION ALL
SELECT 'admissions', COUNT(*) FROM admissions
UNION ALL
SELECT 'treatments', COUNT(*) FROM treatments
UNION ALL
SELECT 'billing', COUNT(*) FROM billing;

-- SECTION 3: PATIENT ANALYSIS

-- 1. Display all patient records
SELECT *
FROM patients;

-- 2. Display patients from Chennai
SELECT *
FROM patients
WHERE city = 'Chennai';

-- 3. Display patients with Private insurance
SELECT *
FROM patients
WHERE insurance_type = 'Private';

-- 4. Display patients born after 1 January 1990
SELECT *
FROM patients
WHERE date_of_birth > '1990-01-01';

-- 5. Count patients by city
SELECT city,
       COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC;

-- 6. Count patients by gender
SELECT gender,
       COUNT(*) AS total_patients
FROM patients
GROUP BY gender;

-- 7. Count patients by insurance type
SELECT insurance_type,
       COUNT(*) AS total_patients
FROM patients
GROUP BY insurance_type
ORDER BY total_patients DESC;

-- 8. Identify the 10 oldest patients
SELECT patient_id,
       patient_name,
       date_of_birth
FROM patients
ORDER BY date_of_birth ASC
LIMIT 10;

-- 9. Identify the 10 youngest patients
SELECT patient_id,
       patient_name,
       date_of_birth
FROM patients
ORDER BY date_of_birth DESC
LIMIT 10;

-- 10. Find patients whose names start with A
SELECT *
FROM patients
WHERE patient_name LIKE 'A%';

-- SECTION 4: APPOINTMENT ANALYSIS

-- 1. Display all appointments
SELECT *
FROM appointments;

-- 2. Count appointments by status
SELECT status,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY status
ORDER BY total_appointments DESC;

-- 3. Calculate total appointments
SELECT COUNT(*) AS total_appointments
FROM appointments;

-- 4. Calculate average patient waiting time
SELECT ROUND(AVG(wait_time_minutes), 2) AS average_waiting_time
FROM appointments;

-- 5. Identify appointments with the highest waiting time
SELECT appointment_id,
       patient_id,
       doctor_id,
       wait_time_minutes
FROM appointments
ORDER BY wait_time_minutes DESC
LIMIT 10;

-- 6. Calculate total cancelled appointments
SELECT COUNT(*) AS total_cancelled_appointments
FROM appointments
WHERE status = 'Cancelled';

-- 7. Calculate appointment cancellation percentage
SELECT
    COUNT(CASE WHEN status = 'Cancelled' THEN 1 END)
        AS cancelled_appointments,
    COUNT(*) AS total_appointments,
    ROUND(
        COUNT(CASE WHEN status = 'Cancelled' THEN 1 END)
        * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage
FROM appointments;

-- 8. Analyze monthly appointment cancellations
SELECT
    MONTH(appointment_date) AS month_number,
    MONTHNAME(appointment_date) AS appointment_month,
    COUNT(*) AS cancelled_appointments
FROM appointments
WHERE status = 'Cancelled'
  AND YEAR(appointment_date) = 2025
GROUP BY MONTH(appointment_date), MONTHNAME(appointment_date)
ORDER BY month_number;

-- SECTION 5: ADMISSION ANALYSIS

-- 1. Display all admission records
SELECT *
FROM admissions;

-- 2. Calculate total hospital admissions
SELECT COUNT(*) AS total_admissions
FROM admissions;

-- 3. Analyze monthly patient admissions
SELECT
    MONTH(admission_date) AS month_number,
    MONTHNAME(admission_date) AS admission_month,
    COUNT(*) AS total_admissions
FROM admissions
WHERE YEAR(admission_date) = 2025
GROUP BY MONTH(admission_date), MONTHNAME(admission_date)
ORDER BY month_number;

-- 4. Identify patients with repeated hospital visits
SELECT
    p.patient_id,
    p.patient_name,
    COUNT(a.admission_id) AS total_visits
FROM patients p
JOIN admissions a
    ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(a.admission_id) > 1
ORDER BY total_visits DESC;

-- 5. Analyze admissions by admission type
SELECT
    admission_type,
    COUNT(*) AS total_admissions
FROM admissions
GROUP BY admission_type
ORDER BY total_admissions DESC;

-- 6. Analyze admissions by discharge status
SELECT
    discharge_status,
    COUNT(*) AS total_admissions
FROM admissions
GROUP BY discharge_status
ORDER BY total_admissions DESC;

-- 7. Calculate average length of hospital stay
SELECT
    ROUND(AVG(length_of_stay), 2) AS average_length_of_stay
FROM admissions;

-- SECTION 6: DEPARTMENT-WISE REVENUE ANALYSIS

-- 1. Calculate total hospital revenue
SELECT
    SUM(total_bill) AS total_billed_revenue
FROM billing;

-- 2. Calculate department-wise revenue
SELECT
    d.department_id,
    d.department_name,
    SUM(b.total_bill) AS total_billing_revenue
FROM departments d
JOIN doctors dc
    ON d.department_id = dc.department_id
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
GROUP BY d.department_id, d.department_name
ORDER BY total_billing_revenue DESC;

-- 3. Analyze department-wise insurance coverage
SELECT
    d.department_name,
    SUM(b.insurance_covered) AS total_insurance_coverage
FROM departments d
JOIN doctors dc
    ON d.department_id = dc.department_id
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
GROUP BY d.department_id, d.department_name
ORDER BY total_insurance_coverage DESC;

-- 4. Analyze department-wise patient payments
SELECT
    d.department_name,
    SUM(b.patient_payment) AS total_patient_payments
FROM departments d
JOIN doctors dc
    ON d.department_id = dc.department_id
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
GROUP BY d.department_id, d.department_name
ORDER BY total_patient_payments DESC;

-- 5. Analyze billing status
SELECT
    payment_status,
    COUNT(*) AS total_billing_records,
    SUM(total_bill) AS total_billed_amount
FROM billing
GROUP BY payment_status
ORDER BY total_billing_records DESC;

-- SECTION 7: DOCTOR PERFORMANCE ANALYSIS

-- 1. Display all doctors
SELECT *
FROM doctors;

-- 2. Count doctors in each department
SELECT
    d.department_name,
    COUNT(dc.doctor_id) AS total_doctors
FROM departments d
LEFT JOIN doctors dc
    ON d.department_id = dc.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_doctors DESC;

-- 3. Identify doctors with the highest number of admissions
SELECT
    dc.doctor_id,
    dc.doctor_name,
    COUNT(a.admission_id) AS total_admissions
FROM doctors dc
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
GROUP BY dc.doctor_id, dc.doctor_name
ORDER BY total_admissions DESC
LIMIT 10;

-- 4. Analyze unique patients handled by each doctor
SELECT
    dc.doctor_id,
    dc.doctor_name,
    COUNT(DISTINCT a.patient_id) AS unique_patients
FROM doctors dc
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
GROUP BY dc.doctor_id, dc.doctor_name
ORDER BY unique_patients DESC
LIMIT 10;

-- 5. Analyze doctor-wise revenue
SELECT
    dc.doctor_id,
    dc.doctor_name,
    SUM(b.total_bill) AS total_billing_revenue
FROM doctors dc
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
GROUP BY dc.doctor_id, dc.doctor_name
ORDER BY total_billing_revenue DESC
LIMIT 10;

-- SECTION 8: TREATMENT COST ANALYSIS

-- 1. Display all treatment records
SELECT *
FROM treatments;

-- 2. Calculate total treatment cost
SELECT
    SUM(treatment_cost) AS total_treatment_cost
FROM treatments;

-- 3. Calculate average treatment cost
SELECT
    ROUND(AVG(treatment_cost), 2) AS average_treatment_cost
FROM treatments;

-- 4. Analyze treatment costs by treatment type
SELECT
    treatment_type,
    COUNT(*) AS total_treatments,
    SUM(treatment_cost) AS total_treatment_cost,
    ROUND(AVG(treatment_cost), 2) AS average_treatment_cost
FROM treatments
GROUP BY treatment_type
ORDER BY average_treatment_cost DESC;

-- 5. Identify the 10 most expensive treatments
SELECT
    treatment_id,
    treatment_name,
    treatment_type,
    treatment_cost
FROM treatments
ORDER BY treatment_cost DESC
LIMIT 10;

-- SECTION 9: BUSINESS INSIGHTS

-- 1. Department receiving the highest number of patients
SELECT
    d.department_name,
    COUNT(DISTINCT a.patient_id) AS total_patients
FROM departments d
JOIN doctors dc
    ON d.department_id = dc.department_id
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
GROUP BY d.department_id, d.department_name
ORDER BY total_patients DESC
LIMIT 1;

-- 2. Department generating the highest revenue
SELECT
    d.department_name,
    SUM(b.total_bill) AS total_revenue
FROM departments d
JOIN doctors dc
    ON d.department_id = dc.department_id
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
JOIN billing b
    ON a.admission_id = b.admission_id
GROUP BY d.department_id, d.department_name
ORDER BY total_revenue DESC
LIMIT 1;

-- 3. Doctor handling the highest number of unique patients
SELECT
    dc.doctor_name,
    COUNT(DISTINCT a.patient_id) AS total_patients
FROM doctors dc
JOIN admissions a
    ON dc.doctor_id = a.doctor_id
GROUP BY dc.doctor_id, dc.doctor_name
ORDER BY total_patients DESC
LIMIT 1;

-- 4. Treatment type with the highest average cost
SELECT
    treatment_type,
    ROUND(AVG(treatment_cost), 2) AS average_cost
FROM treatments
GROUP BY treatment_type
ORDER BY average_cost DESC
LIMIT 1;

-- 5. Appointment status with the highest number of records
SELECT
    status,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY status
ORDER BY total_appointments DESC
LIMIT 1;

-- 6. Month with the highest number of admissions in 2025
SELECT
    MONTHNAME(admission_date) AS admission_month,
    COUNT(*) AS total_admissions
FROM admissions
WHERE YEAR(admission_date) = 2025
GROUP BY MONTH(admission_date), MONTHNAME(admission_date)
ORDER BY total_admissions DESC
LIMIT 1;