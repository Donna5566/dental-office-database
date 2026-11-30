# Backup and Recovery

## Database Backup

I created a backup of my dental office database using the mysqldump command.

The command used was:

sudo mysqldump dental_office_db > dental_office_milestone7_backup.sql

The backup file was created on November 30, 2026.

The file size was approximately 13 KB.

This backup helps protect the dental office database from data loss.

## Database Recovery 

The database can be restored using the MySQL command.

First, create a database for recovery.

Then import the backup SQL file into the recovery database.

The restored database should be tested to make sure all tables and records are available.

This process helps the dental office recover information if data is lost.

## Recovery Test Results

Date: November 30,2026

A backup recovery test was completed using a seperate database named dental_office_recovery_test.

The backup was restored sucessfully.

Verification Results:
- 6 database tables restored
- 2 database views restored
- 11 appointment records verified
- No errors reported during restoration

Conclusion:
The backup and recovery test was successful. The original dental office database remained unchanges.o

