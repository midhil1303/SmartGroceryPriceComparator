#!/bin/bash

echo "Smart Grocery Price Comparator - Database Setup Script"
echo "==================================================="
echo

# Check if MySQL is available
if ! command -v mysql &> /dev/null; then
    echo "ERROR: MySQL is not installed or not in PATH"
    echo "Please install MySQL and add it to your system PATH"
    exit 1
fi

echo "MySQL found. Setting up database..."
echo

# Prompt for MySQL root password
read -s -p "Enter MySQL root password: " mysql_password
echo

# Create database
echo "Creating database..."
mysql -u root -p"$mysql_password" -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;"
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to create database. Please check your MySQL credentials."
    exit 1
fi

# Import schema
echo "Importing database schema..."
mysql -u root -p"$mysql_password" grocery_comparator < database/schema.sql
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to import schema."
    exit 1
fi

# Import sample data
echo "Importing sample data..."
mysql -u root -p"$mysql_password" grocery_comparator < database/sample_data.sql
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to import sample data."
    exit 1
fi

echo
echo "Database setup completed successfully!"
echo
echo "You can now run the application with: mvn spring-boot:run"
echo


