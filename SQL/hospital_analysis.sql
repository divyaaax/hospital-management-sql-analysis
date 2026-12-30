-- =====================================
-- HOSPITAL MANAGEMENT ANALYTICS
-- =====================================

-- 1. PATIENTS TABLE

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50)
);

INSERT INTO patients VALUES
(1, 'Rahul', 25, 'Male', 'Hyderabad'),
(2, 'Priya', 30, 'Female', 'Delhi'),
(3, 'Arjun', 45, 'Male', 'Mumbai'),
(4, 'Sneha', 28, 'Female', 'Hyderabad'),
(5, 'Kiran', 50, 'Male', 'Chennai'),
(6, 'Ananya', 35, 'Female', 'Bangalore'),
(7, 'Vikram', 42, 'Male', 'Hyderabad'),
(8, 'Meena', 55, 'Female', 'Mumbai');


-- 2. DOCTORS TABLE

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(50),
    department VARCHAR(50)
);

INSERT INTO doctors VALUES
(101, 'Dr. Sharma', 'Cardiology', 'Cardiology'),
(102, 'Dr. Reddy', 'Neurology', 'Neurology'),
(103, 'Dr. Priya', 'Pediatrics', 'Pediatrics'),
(104, 'Dr. Kumar', 'Orthopedics', 'Orthopedics'),
(105, 'Dr. Mehta', 'Dermatology', 'Dermatology');


-- 3. DEPARTMENTS TABLE

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);

INSERT INTO departments VALUES
(1, 'Cardiology', 'Floor 1'),
(2, 'Neurology', 'Floor 2'),
(3, 'Pediatrics', 'Floor 3'),
(4, 'Orthopedics', 'Floor 4'),
(5, 'Dermatology', 'Floor 5');


-- 4. APPOINTMENTS TABLE

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

INSERT INTO appointments VALUES
(1001, 1, 101, '2026-01-10', 'Completed'),
(1002, 2, 102, '2026-01-11', 'Completed'),
(1003, 3, 103, '2026-01-12', 'Cancelled'),
(1004, 4, 101, '2026-01-13', 'Completed'),
(1005, 5, 104, '2026-01-14', 'Completed'),
(1006, 6, 105, '2026-01-15', 'Pending'),
(1007, 7, 102, '2026-01-16', 'Completed'),
(1008, 8, 103, '2026-01-17', 'Completed'),
(1009, 1, 101, '2026-01-18', 'Completed'),
(1010, 4, 104, '2026-01-19', 'Cancelled');


-- 5. BILLING TABLE

CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    bill_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT INTO billing VALUES
(501, 1, 1001, 5000, 'Paid'),
(502, 2, 1002, 7000, 'Paid'),
(503, 3, 1003, 3000, 'Unpaid'),
(504, 4, 1004, 4500, 'Paid'),
(505, 5, 1005, 6000, 'Paid'),
(506, 6, 1006, 2500, 'Unpaid'),
(507, 7, 1007, 8000, 'Paid'),
(508, 8, 1008, 3500, 'Paid'),
(509, 1, 1009, 2000, 'Paid'),
(510, 4, 1010, 4000, 'Unpaid');


-- =====================================
-- DATA ANALYSIS QUERIES
-- =====================================

-- 1. Display all patients

SELECT * FROM patients;


-- 2. Total number of patients

SELECT COUNT(*) AS total_patients
FROM patients;


-- 3. Patients from Hyderabad

SELECT *
FROM patients
WHERE city = 'Hyderabad';


-- 4. Total appointments

SELECT COUNT(*) AS total_appointments
FROM appointments;


-- 5. Completed appointments

SELECT COUNT(*) AS completed_appointments
FROM appointments
WHERE status = 'Completed';


-- 6. Cancelled appointments

SELECT COUNT(*) AS cancelled_appointments
FROM appointments
WHERE status = 'Cancelled';


-- 7. Doctor-wise appointment count

SELECT 
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_name;


-- 8. Department-wise doctors

SELECT 
    department,
    COUNT(*) AS total_doctors
FROM doctors
GROUP BY department;


-- 9. Total hospital revenue collected

SELECT 
    SUM(bill_amount) AS total_revenue
FROM billing
WHERE payment_status = 'Paid';


-- 10. Total unpaid amount

SELECT 
    SUM(bill_amount) AS unpaid_amount
FROM billing
WHERE payment_status = 'Unpaid';


-- 11. Highest patient bill

SELECT MAX(bill_amount) AS highest_bill
FROM billing;


-- 12. Average patient bill

SELECT AVG(bill_amount) AS average_bill
FROM billing;


-- 13. Patient-wise billing details

SELECT
    p.patient_name,
    b.bill_amount,
    b.payment_status
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id;


-- 14. Doctor-wise patient details

SELECT
    d.doctor_name,
    p.patient_name,
    a.appointment_date,
    a.status
FROM appointments a
JOIN doctors d
ON a.doctor_id = d.doctor_id
JOIN patients p
ON a.patient_id = p.patient_id;


-- 15. Top 5 patients by total billing amount

SELECT
    p.patient_name,
    SUM(b.bill_amount) AS total_billing
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name
ORDER BY total_billing DESC
LIMIT 5;


-- 16. Monthly appointment count

SELECT
    MONTH(appointment_date) AS month_number,
    COUNT(*) AS total_appointments
FROM appointments
GROUP BY MONTH(appointment_date)
ORDER BY month_number;


-- 17. Patients with multiple appointments

SELECT
    p.patient_name,
    COUNT(a.appointment_id) AS visit_count
FROM patients p
JOIN appointments a
ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(a.appointment_id) > 1;


-- 18. Department-wise revenue

SELECT
    d.department,
    SUM(b.bill_amount) AS total_revenue
FROM billing b
JOIN appointments a
ON b.appointment_id = a.appointment_id
JOIN doctors d
ON a.doctor_id = d.doctor_id
WHERE b.payment_status = 'Paid'
GROUP BY d.department
ORDER BY total_revenue DESC;


SELECT *
FROM billing
WHERE bill_amount > (
    SELECT AVG(bill_amount)
    FROM billing
);
-- 19. Doctors with the highest appointments

SELECT 
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors d
JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_appointments DESC;

SELECT
    p.patient_name,
    b.bill_amount,
    b.payment_status
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Unpaid';

SELECT
    d.doctor_name,
    SUM(b.bill_amount) AS total_revenue
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_revenue DESC
LIMIT 3;

SELECT
    p.patient_id,
    p.patient_name
FROM patients p
LEFT JOIN appointments a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

SELECT
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed,
    ROUND(
        SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS completion_percentage
FROM appointments;

-- 24. Find the second-highest bill amount

SELECT MAX(bill_amount) AS second_highest_bill
FROM billing
WHERE bill_amount < (SELECT MAX(bill_amount) FROM billing);


-- 25. Find doctors with more than one appointment

SELECT d.doctor_name, COUNT(*) AS total_appointments
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
HAVING COUNT(*) > 1;


-- 26. Find average bill by payment status

SELECT payment_status, AVG(bill_amount) AS average_bill
FROM billing
GROUP BY payment_status;


-- 27. Find the oldest patient

SELECT *
FROM patients
ORDER BY age DESC
LIMIT 1;


-- 28. Find patients above the average age

SELECT *
FROM patients
WHERE age > (SELECT AVG(age) FROM patients);


-- 29. Calculate gender-wise patient count

SELECT gender, COUNT(*) AS total_patients
FROM patients
GROUP BY gender;


-- 30. Calculate city-wise patient count

SELECT city, COUNT(*) AS total_patients
FROM patients
GROUP BY city
ORDER BY total_patients DESC;


-- 31. Find doctors without appointments

SELECT d.doctor_name
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;


-- 32. Calculate total revenue by payment status

SELECT payment_status, SUM(bill_amount) AS total_amount
FROM billing
GROUP BY payment_status;


-- 33. Rank doctors by appointment count

SELECT
    d.doctor_name,
    COUNT(a.appointment_id) AS total_appointments,
    RANK() OVER (ORDER BY COUNT(a.appointment_id) DESC) AS doctor_rank
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;


-- 34. Find each patient's total spending

SELECT
    p.patient_name,
    SUM(b.bill_amount) AS total_spending
FROM patients p
JOIN billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.patient_name
ORDER BY total_spending DESC;


-- 35. Calculate appointment status distribution

SELECT
    status,
    COUNT(*) AS total_appointments,
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM appointments), 2) AS percentage
FROM appointments
GROUP BY status;
