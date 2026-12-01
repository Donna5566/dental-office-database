USE dental_office_db;

CREATE TABLE IF NOT EXISTS Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS Dentist (
       dentist_id INT AUTO_INCREMENT PRIMARY KEY,
       first_name VARCHAR(50) NOT NULL,
       last_name VARCHAR(50) NOT NULL,
       specialty VARCHAR(100),
       phone VARCHAR(20),
       email VARCHAR(100)
);



CREATE TABLE IF NOT EXISTS Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(20),
    patient_id INT,
    dentist_id INT
);

CREATE TABLE IF NOT EXISTS Service (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100),
    description VARCHAR(225),
    cost DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS Treatment (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_date DATE,
    notes VARCHAR(255),
    appointment_id INT,
    service_id INT,
    dentist_id INT
);

CREATE TABLE IF NOT EXISTS Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    appointment_id INT
);

