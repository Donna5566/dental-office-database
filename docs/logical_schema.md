# Dental Office Logical Database Schema
## Patient
-PatientID INT PRIMARY KEY
-FirstName VARCHAR(50)
-LastName VARCHAR(50)
-DateofBirth DATE
-Phone VARCHAR(20)
-Email VARCHAR(100)
-Address VARCHAR(255)

## Dentist
-DentistID INT PRIMARY KEY
-FirstName VARCHAR(50)
-LastName VARCHAR(50)
Specialty VARCHAR(100)

## Appointment
-AppointmentID INT PRIMARY KEY
-AppointmentDate DATE
-AppointmentTime TIME
-Status VARCHAR(20)
-PatientID INT FOREIGN KEY
-DentistID INT FOREIGN KEY

PatientID references Patient(PatientID).
DentistID references Dentist(DentistID).

## Service
-ServiceID INT PRIMARY KEY
-ServiceName VARCHAR(100)
-Description VARCHAR(225)
-Cost DECIMAL(10,2)

## Treatment
-TreatmentID INT PRIMARY KEY
-TreatmentDate DATE
-Notes VARCHAR(255)
-AppointmentID INT FOREIGN KEY
-ServiceID INT FOREIGN KEY
-DentistID INT FOREIGN KEY

AppointmentID referrences Appointment(AppointmentID).
ServiceID references Service(ServiceID).
DentistID references Dentist(DentistID).

## Payment
-PaymentID INT PRIMARY KEY
-PaymentDate DATE
-Amount DECIMAL(10,2)
-PaymentMethod VARCHAR(50)
AppointmentID INT FOREIGN KEY

AppointmentID references Appointment(AppointmentID).
