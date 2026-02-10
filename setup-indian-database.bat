@echo off
echo Smart Grocery Price Comparator - Indian Database Setup Script
echo ============================================================
echo.

REM Check if MySQL is available
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL is not installed or not in PATH
    echo Please install MySQL and add it to your system PATH
    pause
    exit /b 1
)

echo MySQL found. Setting up Indian grocery database...
echo.

REM Prompt for MySQL root password
set /p mysql_password="Enter MySQL root password: "

REM Create database
echo Creating database...
mysql -u root -p%mysql_password% -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;"
if %errorlevel% neq 0 (
    echo ERROR: Failed to create database. Please check your MySQL credentials.
    pause
    exit /b 1
)

REM Import schema
echo Importing database schema...
mysql -u root -p%mysql_password% grocery_comparator < database/schema.sql
if %errorlevel% neq 0 (
    echo ERROR: Failed to import schema.
    pause
    exit /b 1
)

REM Import Indian sample data
echo Importing Indian grocery data...
mysql -u root -p%mysql_password% grocery_comparator < database/indian_sample_data.sql
if %errorlevel% neq 0 (
    echo ERROR: Failed to import Indian sample data.
    pause
    exit /b 1
)

echo.
echo Indian grocery database setup completed successfully!
echo.
echo Stores added: Big Bazaar, Reliance Fresh, DMart, More, Spencer's, Star Bazaar, HyperCity
echo Products added: Banana, Milk, Bread, Eggs, Chicken, Rice, Apple, Potato, Onion, Paneer, etc.
echo Prices are in Indian Rupees (INR)
echo.
echo You can now run the application with: mvn spring-boot:run
echo.
pause


