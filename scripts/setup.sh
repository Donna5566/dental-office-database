#!/bin/bash
set -e

cd "$(dirname "$0")/.."

echo "Setting up Dental Office Database..."

mysql -u root -p < sql/01_create_database.sql
mysql -u root -p < sql/02_create_tables.sql
mysql -u root -p < sql/03_constraints.sql
mysql -u root -p < sql/04_seed_data.sql
mysql -u root -p dental_office_db < sql/06_views.sql
mysql -u root -p dental_office_db < sql/07_indexes.sql 


echo "Database setup complete!"

