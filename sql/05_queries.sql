-- Query 1: Display all patients
-- Basic SELECT

SELECT * FROM Patient;

-- Query 2: Find patients with Gmail addresses
-- Filtering with WHERE

SELECT *
FROM Patient
WHERE email LIKE '%gmail.com';

-- Query 3: List patients alphabetically
-- Sorting with ORDER BY

SELECT *
FROM Patient
ORDER BY last_name ASC;

-- Query 4: Show patients and their appointments
-- Multi-table JOIN

SELECT
    Patient.first_name,
    Patient.last_name, 
    Appointment.appointment_date
FROM Patient
JOIN  Appointment
ON Patient.patient_id = Appointment.patient_id;

-- Query 5: Show patients, appointments, and treatments
-- Three-table JOIN

SELECT 
    Patient.first_name,
    Patient.last_name,
    Appointment.appointment_date,
    Treatment.treatment_date
FROM Patient
Join Appointment
    ON Patient.patient_id = Appointment.patient_id
JOIN Treatment
    ON Appointment.appointment_id = Treatment.appointment_id;

-- Query 6: Count appointments for each patient
-- Group BY

SELECT
    patient_id,
    COUNT(*) AS total_appointments
FROM Appointment
GROUP BY patient_id;

-- Query 7: Count the total numbbber of patients
-- Aggregate function COUNT

SELECT
    COUNT(*) AS total_patients
FROM Patient;

-- Query 8: Find patients with more than one appointment
-- Group BY with HAVING

SELECT
    patient_id,
    COUNT(*) AS total_appointments
FROM Appointment
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- Query 9: Find patients who have appointments
-- Subquery using IN

SELECT
    first_name,
    last_name
FROM Patient
WHERE patient_id IN (
    SELECT patient_id
    FROM Appointment
);

-- Query 10: Find patients without email addresses
-- NULL handling using IS NULL

SELECT
    first_name,
    last_name,
    email
FROM Patient
WHERE email IS NULL;

-- Query 11: Which patients have the most appointments?
-- Business question: Identify frequent patients

SELECT
    Patient.first_name,
    Patient.last_name,
    COUNT(Appointment.appointment_id) AS total_appointments
FROM Patient
JOIN Appointment
    ON Patient.patient_id = Appointment.patient_id
GROUP BY
    Patient.patient_id,
    Patient.first_name,
    Patient.last_name
ORDER BY total_appointments DESC;

