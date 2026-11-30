# Database Security

## User Roles and Permissions

Two database users were created to protect the dental office database.

## Office Staff

The office_staff user has SELECT and UPDATE permissions on the Appointment table.

This allows staff to view and update appointments but not delete the record.

### Reporting User 

The report_user has SELECT permission on the dental_office_db database.

This user can view records but cannot insert, update, or delete information.

## Security Testing

I used the SHOW GRANTS command to verify both users' permissions.

Both users had the correct permissions.

These restrictions help protect patient information and prevent unauthorized database changes.

## Password Protection

Database passwords should be kept private and secure.

Passwords should never be uploaded to Github or stored in public files.

The security SQL file should not contain actual passwords.

Protecting login credentials helps prevent unauthorized access to the dental office database.

