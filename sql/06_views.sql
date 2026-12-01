CREATE OR REPLACE VIEW appointment_summary AS
SELECT
    appointment_id,
    appointment_date,
    appointment_time,
    status,
    patient_id,
    dentist_id
FROM Appointment;

CREATE OR REPLACE VIEW payment_summary AS
SELECT 
    payment_id,
    payment_date,
    amount,
    payment_method,
    appointment_id
FROM Payment;


