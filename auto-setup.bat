@echo off
setlocal enabledelayedexpansion

echo ================================================================
echo    Smart Grocery Price Comparator - Automated Setup Script
echo ================================================================
echo.
echo This script will automatically:
echo 1. Check and install MySQL if needed
echo 2. Start MySQL service
echo 3. Create database and import data
echo 4. Configure application properties
echo 5. Start the Spring Boot application
echo.

REM Check if running as administrator
net session >nul 2>&1
if %errorLevel% == 0 (
    echo Running with administrator privileges... ✓
) else (
    echo WARNING: Not running as administrator. Some operations may fail.
    echo Please run this script as administrator for best results.
    echo.
)

REM Step 1: Check if MySQL is installed
echo [1/6] Checking MySQL installation...
mysql --version >nul 2>&1
if %errorlevel% == 0 (
    echo MySQL is already installed ✓
    mysql --version
) else (
    echo MySQL not found. Installing MySQL...
    call :install_mysql
)

REM Step 2: Start MySQL service
echo.
echo [2/6] Starting MySQL service...
net start MySQL80 >nul 2>&1
if %errorlevel% == 0 (
    echo MySQL service started successfully ✓
) else (
    echo Attempting to start MySQL service...
    sc start MySQL80 >nul 2>&1
    if %errorlevel% == 0 (
        echo MySQL service started ✓
    ) else (
        echo WARNING: Could not start MySQL service automatically.
        echo Please start it manually from Services.msc
    )
)

REM Step 3: Wait for MySQL to be ready
echo.
echo [3/6] Waiting for MySQL to be ready...
timeout /t 5 /nobreak >nul

REM Step 4: Setup database
echo.
echo [4/6] Setting up database...
call :setup_database

REM Step 5: Configure application
echo.
echo [5/6] Configuring application properties...
call :configure_app

REM Step 6: Start application
echo.
echo [6/6] Starting Spring Boot application...
echo.
echo ================================================================
echo    Setup Complete! Starting application...
echo ================================================================
echo.
echo The application will be available at: http://localhost:8080
echo Press Ctrl+C to stop the application
echo.

REM Start the Spring Boot application
mvn spring-boot:run

goto :eof

REM Function to install MySQL
:install_mysql
echo.
echo Installing MySQL...
echo Please wait while MySQL is being installed...

REM Download MySQL installer (simplified approach)
echo Downloading MySQL Installer...
powershell -Command "& {Invoke-WebRequest -Uri 'https://dev.mysql.com/get/Downloads/MySQLInstaller/mysql-installer-community-8.0.35.0.msi' -OutFile 'mysql-installer.msi'}"

if exist mysql-installer.msi (
    echo Installing MySQL...
    msiexec /i mysql-installer.msi /quiet /norestart
    del mysql-installer.msi
    echo MySQL installation completed ✓
) else (
    echo ERROR: Could not download MySQL installer.
    echo Please install MySQL manually from: https://dev.mysql.com/downloads/installer/
    pause
    exit /b 1
)
goto :eof

REM Function to setup database
:setup_database
echo Setting up database...

REM Try to connect without password first (common default)
mysql -u root -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;" >nul 2>&1
if %errorlevel% == 0 (
    echo Database created successfully ✓
    set MYSQL_PASSWORD=
) else (
    REM Try with common passwords
    for %%p in ("password" "root" "admin" "123456" "") do (
        mysql -u root -p%%~p -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;" >nul 2>&1
        if !errorlevel! == 0 (
            echo Database created successfully ✓
            set MYSQL_PASSWORD=%%~p
            goto :db_created
        )
    )
    
    REM If all else fails, prompt for password
    echo Could not connect to MySQL automatically.
    set /p MYSQL_PASSWORD="Please enter your MySQL root password: "
    mysql -u root -p%MYSQL_PASSWORD% -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;"
    if %errorlevel% neq 0 (
        echo ERROR: Could not create database. Please check your MySQL credentials.
        pause
        exit /b 1
    )
)

:db_created
echo Importing database schema...
if "%MYSQL_PASSWORD%"=="" (
    mysql -u root grocery_comparator < database/schema.sql
) else (
    mysql -u root -p%MYSQL_PASSWORD% grocery_comparator < database/schema.sql
)

if %errorlevel% neq 0 (
    echo ERROR: Failed to import schema.
    pause
    exit /b 1
)

echo Importing Indian sample data...
if "%MYSQL_PASSWORD%"=="" (
    mysql -u root grocery_comparator < database/indian_sample_data.sql
) else (
    mysql -u root -p%MYSQL_PASSWORD% grocery_comparator < database/indian_sample_data.sql
)

if %errorlevel% neq 0 (
    echo ERROR: Failed to import sample data.
    pause
    exit /b 1
)

echo Database setup completed successfully ✓
goto :eof

REM Function to configure application
:configure_app
echo Configuring application properties...

REM Create backup of original properties
if not exist src\main\resources\application.properties.backup (
    copy src\main\resources\application.properties src\main\resources\application.properties.backup >nul
)

REM Update application properties with MySQL password
if "%MYSQL_PASSWORD%"=="" (
    powershell -Command "(Get-Content 'src\main\resources\application.properties') -replace 'spring.datasource.password=password', 'spring.datasource.password=' | Set-Content 'src\main\resources\application.properties'"
) else (
    powershell -Command "(Get-Content 'src\main\resources\application.properties') -replace 'spring.datasource.password=password', 'spring.datasource.password=%MYSQL_PASSWORD%' | Set-Content 'src\main\resources\application.properties'"
)

echo Application configuration updated ✓
goto :eof


