
USE dental_office_db;

-- Sample patient records
INSERT INTO Patient
(first_name, last_name, date_of_birth, phone, email)
VALUES
('John', 'Smith', '1985-04-12', '2025550101', 'john@example.com'),
('Mary', 'Johnson', '1990-07-25', '2025550102', 'mary@example.com'),
('James', 'Brown', '1978-11-03', '2025550103', 'james@example.com'),
('Lisa', 'Davis', '1995-02-18', '2025550104', 'lisa@example.com'),
('Robert', 'Wilson', '1982-09-30', '2025550105', 'robert@example.com');

-- Additional sample patient records
INSERT INTO Patient
(first_name, last_name, date_of_birth, phone, email)
VALUES
('Angela', 'Thomas', '1988-06-14', '2025550106', 'angela@example.com'),
('Michael', 'Harris', '1992-03-21', '2025550107', 'michael@example.com'),
('Jennifer', 'Martin', '1980-12-05', '2025550108', 'jennifer@example.com'),
('David', 'Jackson', '1975-08-17', '2025550109', 'david@example.com'),
('Nicole', 'White', '1998-10-09', '2025550110', 'nicole@example.com');

INSERT INTO Dentist
(first_name, last_name, specialty, phone, email)
VALUES
('Sarah', 'Williams', 'General Dentistry', '2025550201', 'sarah@example.com'),
('James', 'Anderson', 'Orthodontics', '2025550202', 'jamesa@example.com'),
('Emily', 'Taylor', 'Pediatric Dentistry', '2025550203', 'emily@example.com'),
('Michael', 'Moore', 'Endodontics', '2025550204', 'michaelm@example.com'),
('Jessica', 'Lee', 'Periodontics', '2025550205', 'jessica@example.com');

-- Sample dental appointments
INSERT INTO Appointment
(appointment_date, appointment_time, status, patient_id, dentist_id)
VALUES
('2026-10-01', '09:00:00', 'Completed', 1, 1),
('2026-10-01', '10:00:00', 'Completed', 2, 2),
('2026-10-02', '11:00:00', 'Completed', 3, 3),
('2026-10-02', '13:00:00', 'Completed', 4, 4),
('2026-10-03', '14:00:00', 'Completed', 5, 5),
('2026-10-05', '09:30:00', 'Completed', 6, 1),
('2026-10-05', '10:30:00', 'Completed', 7, 2),
('2026-10-06', '11:30:00', 'Completed', 8, 3),
('2026-12-02', '13:30:00', 'Scheduled', 9, 4),
('2026-12-03', '15:00:00', 'Scheduled', 10,5);

-- Sample dental services
INSERT INTO Service
(service_name, description, cost)
VALUES
('Dental Cleaning', 'Routine teeth cleaning', 100.00),
('Dental Filling', 'Treatment for tooth cavities', 150.00),
('Root Canal', 'Treatment for infected tooth', 800.00),
('Tooth Extraction', 'Removal of a tooth', 200.00),
('Teeth Whitening', 'Cosmetic teeth whitening', 300.00);

-- Sample dental treatment records
INSERT INTO Treatment
(treatment_date, notes, appointment_id, service_id, dentist_id)
VALUES
('2026-10-01', 'Routine cleaning completed', 1, 1, 1),
('2026-10-01', 'Dental filling completed', 2, 2, 2),
('2026-10-02', 'Root canal completed', 3, 3, 3),
('2026-10-02', 'Tooth extraction completed', 4, 4, 4),
('2026-10-03', 'Teeth whitening completed', 5, 5, 5),
('2026-10-05', 'Routine cleaning completed', 6, 1, 1),
('2026-10-05', 'Dental filling completed', 7, 2, 2),
('2026-10-06', 'Follow-up cleaning completed', 6, 1, 1),
('2026-10-06', 'Follow-up filling completed', 7, 2, 2);

-- Sample dental payment records
INSERT INTO Payment
(payment_date, amount, payment_method, appointment_id)
VALUES
('2026-10-01', 100.00, 'Cash', 1),
('2026-10-01', 150.00, 'Credit Card', 2),
('2026-10-02', 800.00, 'Insurance', 3),
('2026-10-02', 200.00, 'Debit Card', 4),
('2026-10-03', 300.00, 'Credit Card', 5),
('2026-10-05', 100.00, 'Insurance', 6),
('2026-10-05', 150.00, 'Cash', 7),
('2026-10-06', 800.00, 'Insurance', 8),
('2026-10-06', 50.00, 'Credit Card', 6),
('2026-10-06', 75.00, 'Debit Card', 7);
