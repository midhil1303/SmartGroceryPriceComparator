@echo off
echo Smart Grocery Price Comparator - Database Setup Script
echo ===================================================
echo.

REM Check if MySQL is available
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: MySQL is not installed or not in PATH
    echo Please install MySQL and add it to your system PATH
    pause
    exit /b 1
)

echo MySQL found. Setting up database...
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

REM Import sample data
echo Importing sample data...
mysql -u root -p%mysql_password% grocery_comparator < database/sample_data.sql
if %errorlevel% neq 0 (
    echo ERROR: Failed to import sample data.
    pause
    exit /b 1
)

echo.
echo Database setup completed successfully!
echo.
echo You can now run the application with: mvn spring-boot:run
echo.
pause


