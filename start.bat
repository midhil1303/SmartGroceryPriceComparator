@echo off
title Smart Grocery Price Comparator - One-Click Setup

echo.
echo  ███████╗███╗   ███╗ █████╗ ██████╗ ████████╗    ██████╗ ██████╗ ██╗ ██████╗ ███████╗
echo  ██╔════╝████╗ ████║██╔══██╗██╔══██╗╚══██╔══╝    ██╔══██╗██╔══██╗██║██╔════╝ ██╔════╝
echo  ███████╗██╔████╔██║███████║██████╔╝   ██║       ██████╔╝██████╔╝██║██║  ███╗█████╗  
echo  ╚════██║██║╚██╔╝██║██╔══██║██╔══██╗   ██║       ██╔═══╝ ██╔══██╗██║██║   ██║██╔══╝  
echo  ███████║██║ ╚═╝ ██║██║  ██║██║  ██║   ██║       ██║     ██║  ██║██║╚██████╔╝███████╗
echo  ╚══════╝╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝       ╚═╝     ╚═╝  ╚═╝╚═╝ ╚═════╝ ╚══════╝
echo.
echo                    🛒 Smart Grocery Price Comparator 🛒
echo                        Indian Stores & Prices (INR)
echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.
echo  This will automatically:
echo  ✓ Check and install MySQL if needed
echo  ✓ Setup database with Indian grocery stores
echo  ✓ Configure the application
echo  ✓ Start the web application
echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.

REM Check if PowerShell is available
powershell -Command "Get-Host" >nul 2>&1
if %errorlevel% == 0 (
    echo Using PowerShell for advanced setup...
    echo.
    powershell -ExecutionPolicy Bypass -File "auto-setup.ps1"
) else (
    echo Using batch script for setup...
    echo.
    call auto-setup.bat
)

echo.
echo  ═══════════════════════════════════════════════════════════════════════════════
echo  Setup completed! The application should now be running.
echo  Open your browser and go to: http://localhost:8080
echo  ═══════════════════════════════════════════════════════════════════════════════
echo.
pause


