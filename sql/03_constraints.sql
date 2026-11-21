USE dental_office_db;

ALTER TABLE Appointment
ADD CONSTRAINT fk_appointment_patient
FOREIGN KEY (patient_id)
REFERENCES Patient(patient_id);

ALTER TABLE Appointment
ADD CONSTRAINT fk_appointment_dentist
FOREIGN KEY (dentist_id)
REFERENCES Dentist(dentist_id);

ALTER TABLE Treatment
ADD CONSTRAINT fk_treatment_appointment 
FOREIGN KEY (appointment_id)
REFERENCES Appointment(appointment_id);

ALTER TABLE Treatment
ADD CONSTRAINT fk_treatment_service
FOREIGN KEY (service_id)
REFERENCES Service(service_id);

ALTER TABLE Treatment
ADD CONSTRAINT fk_treatment_dentist
FOREIGN KEY (dentist_id)
REFERENCES Dentist(dentist_id);

ALTER TABLE Payment
ADD CONSTRAINT fk_payment_appointment
FOREIGN KEY (appointment_id)
REFERENCES Appointment(appointment_id);
