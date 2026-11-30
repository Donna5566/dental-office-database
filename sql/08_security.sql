-- Create office staff user
CREATE USER 'office_staff'@'localhost'
IDENTIFIED BY 'REPLACE_WITH_SECURE_PASSWORD';

-- Allow staff to view and update appointments
GRANT SELECT, UPDATE
ON dental_office_db.Appointment
TO 'office_staff'@'localhost';

-- Create reporting user
CREATE USER 'report_user'@'localhost'
IDENTIFIED BY 'REPLACE_WITH_SECURE_PASSWORD';

-- Allow reporting user to view records only
GRANT SELECT
ON dental_office_db.*
TO 'report_user'@'localhost';
