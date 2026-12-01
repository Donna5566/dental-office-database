#!/bin/bash
set -e

cd "$(dirname "$0")/.."

echo "Setting up Dental Office Database..."

sudo mysql < sql/01_create_database.sql
sudo mysql < sql/02_create_tables.sql
#sudo mysql < sql/03_constraints.sql
sudo mysql < sql/04_seed_data.sql
sudo mysql dental_office_db < sql/06_views.sql
# sudo mysql dental_office_db < sql/07_indexes.sql


echo "Database setup complete!"

