#!/bin/bash

echo "Smart Grocery Price Comparator - Indian Database Setup Script"
echo "============================================================"
echo

# Check if MySQL is available
if ! command -v mysql &> /dev/null; then
    echo "ERROR: MySQL is not installed or not in PATH"
    echo "Please install MySQL and add it to your system PATH"
    exit 1
fi

echo "MySQL found. Setting up Indian grocery database..."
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

# Import Indian sample data
echo "Importing Indian grocery data..."
mysql -u root -p"$mysql_password" grocery_comparator < database/indian_sample_data.sql
if [ $? -ne 0 ]; then
    echo "ERROR: Failed to import Indian sample data."
    exit 1
fi

echo
echo "Indian grocery database setup completed successfully!"
echo
echo "Stores added: Big Bazaar, Reliance Fresh, DMart, More, Spencer's, Star Bazaar, HyperCity"
echo "Products added: Banana, Milk, Bread, Eggs, Chicken, Rice, Apple, Potato, Onion, Paneer, etc."
echo "Prices are in Indian Rupees (INR)"
echo
echo "You can now run the application with: mvn spring-boot:run"
echo


