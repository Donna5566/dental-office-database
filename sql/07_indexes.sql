CREATE INDEX idx_appointment_date
ON Appointment(appointment_date);

CREATE INDEX idx_payment_date
ON Payment(payment_date);

CREATE INDEX idx_patient_appointment
ON Appointment(patient_id);
