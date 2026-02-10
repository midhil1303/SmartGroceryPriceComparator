# Smart Grocery Price Comparator - Automated Setup Script (PowerShell)
# This script automatically sets up everything needed to run the application

param(
    [string]$MySQLPassword = "",
    [switch]$SkipMySQLInstall = $false,
    [switch]$SkipDatabaseSetup = $false
)

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "   Smart Grocery Price Comparator - Automated Setup Script" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if running as administrator
function Test-Administrator {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Function to install MySQL
function Install-MySQL {
    Write-Host "[1/6] Installing MySQL..." -ForegroundColor Yellow
    
    try {
        # Download MySQL installer
        $mysqlUrl = "https://dev.mysql.com/get/Downloads/MySQLInstaller/mysql-installer-community-8.0.35.0.msi"
        $installerPath = "$env:TEMP\mysql-installer.msi"
        
        Write-Host "Downloading MySQL installer..." -ForegroundColor Gray
        Invoke-WebRequest -Uri $mysqlUrl -OutFile $installerPath -UseBasicParsing
        
        # Install MySQL silently
        Write-Host "Installing MySQL (this may take a few minutes)..." -ForegroundColor Gray
        Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$installerPath`" /quiet /norestart" -Wait
        
        # Clean up installer
        Remove-Item $installerPath -Force
        
        Write-Host "MySQL installed successfully ✓" -ForegroundColor Green
        
        # Add MySQL to PATH
        $mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin"
        if (Test-Path $mysqlPath) {
            $currentPath = [Environment]::GetEnvironmentVariable("PATH", "Machine")
            if ($currentPath -notlike "*$mysqlPath*") {
                [Environment]::SetEnvironmentVariable("PATH", "$currentPath;$mysqlPath", "Machine")
                $env:PATH += ";$mysqlPath"
            }
        }
        
    } catch {
        Write-Host "ERROR: Failed to install MySQL automatically." -ForegroundColor Red
        Write-Host "Please install MySQL manually from: https://dev.mysql.com/downloads/installer/" -ForegroundColor Yellow
        exit 1
    }
}

# Function to start MySQL service
function Start-MySQLService {
    Write-Host "[2/6] Starting MySQL service..." -ForegroundColor Yellow
    
    try {
        $service = Get-Service -Name "MySQL80" -ErrorAction SilentlyContinue
        if ($service) {
            if ($service.Status -ne "Running") {
                Start-Service -Name "MySQL80"
                Write-Host "MySQL service started ✓" -ForegroundColor Green
            } else {
                Write-Host "MySQL service already running ✓" -ForegroundColor Green
            }
        } else {
            Write-Host "WARNING: MySQL80 service not found. Please start MySQL manually." -ForegroundColor Yellow
        }
        
        # Wait for MySQL to be ready
        Write-Host "Waiting for MySQL to be ready..." -ForegroundColor Gray
        Start-Sleep -Seconds 10
        
    } catch {
        Write-Host "WARNING: Could not start MySQL service automatically." -ForegroundColor Yellow
    }
}

# Function to setup database
function Setup-Database {
    Write-Host "[3/6] Setting up database..." -ForegroundColor Yellow
    
    $password = $MySQLPassword
    if ([string]::IsNullOrEmpty($password)) {
        # Try common passwords
        $commonPasswords = @("", "password", "root", "admin", "123456")
        
        foreach ($pwd in $commonPasswords) {
            try {
                if ([string]::IsNullOrEmpty($pwd)) {
                    mysql -u root -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;" 2>$null
                } else {
                    mysql -u root -p$pwd -e "CREATE DATABASE IF NOT EXISTS grocery_comparator;" 2>$null
                }
                
                if ($LASTEXITCODE -eq 0) {
                    $password = $pwd
                    Write-Host "Database created successfully ✓" -ForegroundColor Green
                    break
                }
            } catch {
                continue
            }
        }
        
        # If still no password found, prompt user
        if ([string]::IsNullOrEmpty($password) -and $LASTEXITCODE -ne 0) {
            $password = Read-Host "Please enter your MySQL root password"
        }
    }
    
    # Import schema
    Write-Host "Importing database schema..." -ForegroundColor Gray
    if ([string]::IsNullOrEmpty($password)) {
        mysql -u root grocery_comparator -e "SOURCE database/schema.sql" 2>$null
    } else {
        mysql -u root -p$password grocery_comparator -e "SOURCE database/schema.sql" 2>$null
    }
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to import schema." -ForegroundColor Red
        exit 1
    }
    
    # Import sample data
    Write-Host "Importing Indian sample data..." -ForegroundColor Gray
    if ([string]::IsNullOrEmpty($password)) {
        mysql -u root grocery_comparator -e "SOURCE database/indian_sample_data.sql" 2>$null
    } else {
        mysql -u root -p$password grocery_comparator -e "SOURCE database/indian_sample_data.sql" 2>$null
    }
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to import sample data." -ForegroundColor Red
        exit 1
    }
    
    Write-Host "Database setup completed successfully ✓" -ForegroundColor Green
    
    # Store password for later use
    $script:MySQLPassword = $password
}

# Function to configure application
function Configure-Application {
    Write-Host "[4/6] Configuring application properties..." -ForegroundColor Yellow
    
    $propertiesFile = "src\main\resources\application.properties"
    
    # Create backup
    if (!(Test-Path "$propertiesFile.backup")) {
        Copy-Item $propertiesFile "$propertiesFile.backup"
    }
    
    # Update password in properties file
    $content = Get-Content $propertiesFile
    $content = $content -replace "spring.datasource.password=password", "spring.datasource.password=$MySQLPassword"
    Set-Content $propertiesFile $content
    
    Write-Host "Application configuration updated ✓" -ForegroundColor Green
}

# Function to verify setup
function Test-Setup {
    Write-Host "[5/6] Verifying setup..." -ForegroundColor Yellow
    
    # Test MySQL connection
    if ([string]::IsNullOrEmpty($MySQLPassword)) {
        $result = mysql -u root grocery_comparator -e "SELECT COUNT(*) as store_count FROM stores;" 2>$null
    } else {
        $result = mysql -u root -p$MySQLPassword grocery_comparator -e "SELECT COUNT(*) as store_count FROM stores;" 2>$null
    }
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Database verification successful ✓" -ForegroundColor Green
        Write-Host "Found stores in database: $($result -split '\s+' | Where-Object {$_ -match '^\d+$'})" -ForegroundColor Gray
    } else {
        Write-Host "WARNING: Database verification failed." -ForegroundColor Yellow
    }
}

# Function to start application
function Start-Application {
    Write-Host "[6/6] Starting Spring Boot application..." -ForegroundColor Yellow
    
    Write-Host ""
    Write-Host "================================================================" -ForegroundColor Cyan
    Write-Host "   Setup Complete! Starting application..." -ForegroundColor Cyan
    Write-Host "================================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "The application will be available at: http://localhost:8080" -ForegroundColor Green
    Write-Host "Press Ctrl+C to stop the application" -ForegroundColor Yellow
    Write-Host ""
    
    # Start Maven Spring Boot
    mvn spring-boot:run
}

# Main execution
try {
    # Check if running as administrator
    if (Test-Administrator) {
        Write-Host "Running with administrator privileges ✓" -ForegroundColor Green
    } else {
        Write-Host "WARNING: Not running as administrator. Some operations may fail." -ForegroundColor Yellow
        Write-Host "Please run this script as administrator for best results." -ForegroundColor Yellow
        Write-Host ""
    }
    
    # Check if MySQL is installed
    $mysqlInstalled = $false
    try {
        mysql --version 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "MySQL is already installed ✓" -ForegroundColor Green
            mysql --version
            $mysqlInstalled = $true
        }
    } catch {
        $mysqlInstalled = $false
    }
    
    # Install MySQL if needed
    if (!$mysqlInstalled -and !$SkipMySQLInstall) {
        Install-MySQL
    } elseif ($SkipMySQLInstall) {
        Write-Host "Skipping MySQL installation as requested." -ForegroundColor Yellow
    }
    
    # Start MySQL service
    Start-MySQLService
    
    # Setup database
    if (!$SkipDatabaseSetup) {
        Setup-Database
    } else {
        Write-Host "Skipping database setup as requested." -ForegroundColor Yellow
    }
    
    # Configure application
    Configure-Application
    
    # Verify setup
    Test-Setup
    
    # Start application
    Start-Application
    
} catch {
    Write-Host "ERROR: Setup failed with error: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Please check the error and try again." -ForegroundColor Yellow
    exit 1
}


