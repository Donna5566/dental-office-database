#Dental Office Data Dictionary
|Table|Colum|Type|Key|NULL|Description|
|---|---|---|---|---|---|
|Patient|PatientID|INT|PK|No|Unique patient identifier|
|Patient|FirstName|VARCHAR(50)||No|Patient first name|
|Patient|LastName|VARCHAR(50)||No|Patient last name|
|Patient|DateOfBirth|DATE||No|Patient date of birth|
|Patient|Phone|VARCHAR(20)||Yes|Patient phone number|
|Patient|Email|VARCHAR(100)||Yes|Patient email address|
|Patient|Address|VARCHAR(255)||Yes|Patient home address|
|Dentist|DentistID|INT|PK|No|Unique dentist identifier|
|Dentist|FirstName|VARCHAR(50)||No|Dentist first name|
|Dentist|LastName|VARCHAR(50)||No|Dentist last name|
|Dentist|Specialty|VARCHAR(100)||Yes|Dentist specialty|
|Appointment|AppointmentID|INT|PK|No|Unique appointment identifier|
|Appointment|AppointmentDate|DATE||No|Date of appointment|
|Appointment|AppointmentTime|TIME||No|Time of appointment|
|Appointment|Status|VARCHAR(20)||No|Appointment status|
|Appointment|PatientID|INT|FK|No|Patient assigned to appointment|
|Appointment|DentistID|INT|FK|No|Patient assigned to appointment|
|Service|ServiceID|INT|PK|No|Unique service identifier|
|Service|ServiceName|VARCHAR(100)||No|Name of dental service|
|Service|Description|VARCHAR(255)||Yes|Description of service|
|Service|Cost|DECIMAL(10,2)||No|Cost of dental service|
|Treatment|TreatmentID|INT|PK|No|Unique treatment identifier|
|Treatment|TreatmentDate|DATE||No|Date treatment was provided|
|Treatment|Notes|VARCHAR(255)||Yes|Treatment notes|
|Treatment|AppointmentID|INT|FK|No|Related appointment|
|Treatment|ServiceID|INT|FK|No|Service providing treatment|
|Treatment|DentistID|INT|FK|No|Dentist providing treatment|
|Payment|PaymentID|INT|PK|No|Unique payment identifier|
|Payment|PaymentDate|DATE||No|Date payment was made|
|Payment|Amount|DECIMAL(10,2)||No|Payment amount|
|Payment|PaymentMethod|VARCHAR(50)||No|Method of payment|
|Payment|AppointmentID|INT|FK|No|Appointment associated with payment|




