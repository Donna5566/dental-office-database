# Database Performance

## Indexes

Three indexes were created to improve the performance of the dental office database.

1. idx_appointment_date
This index helps the database find appointments by date more efficiently.

2. idx_payment_date
This index helps the database search payment records by date.

3. idx_patient_appointment
This index helps the database find appointments for a specific patient.

## Performance Testing

I used the EXPLAIN command to test the performance of the Appointment table.

The test searched for appointments scheduled on December 2, 2026.

MySQL used the idx_appointment_date index to find the matching records.

This shows how indexes can help the database search more efficiently. 
