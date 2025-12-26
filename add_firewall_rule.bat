@echo off
REM ============================================
REM Windows Firewall Rule for Wejha Backend
REM ============================================
REM 
REM This script creates a Windows Firewall rule to allow
REM incoming connections on port 8000 (Backend API)
REM 
REM HOW TO USE:
REM 1. Right-click this file
REM 2. Select "Run as administrator"
REM 3. Click "Yes" when prompted
REM 
REM ============================================

echo.
echo ============================================
echo Adding Windows Firewall Rule for Port 8000
echo ============================================
echo.

REM Check if running as administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: This script must be run as Administrator!
    echo Please right-click and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

echo Creating inbound firewall rule for port 8000...
echo.

REM Delete existing rule if it exists (to avoid conflicts)
netsh advfirewall firewall delete rule name="Wejha Backend API - Port 8000" >nul 2>&1

REM Create new firewall rule
netsh advfirewall firewall add rule ^
    name="Wejha Backend API - Port 8000" ^
    dir=in ^
    action=allow ^
    protocol=TCP ^
    localport=8000 ^
    profile=private,public ^
    description="Allow incoming connections to Wejha Laravel backend on port 8000"

if %errorLevel% equ 0 (
    echo.
    echo ============================================
    echo SUCCESS! Firewall rule created successfully
    echo ============================================
    echo.
    echo Port 8000 is now accessible from other devices
    echo on your network.
    echo.
    echo Next steps:
    echo 1. Make sure your backend Docker is running
    echo 2. Hot restart your Flutter app (Press 'R')
    echo 3. Try creating an account on your phone
    echo.
) else (
    echo.
    echo ============================================
    echo ERROR! Failed to create firewall rule
    echo ============================================
    echo.
    echo Please check:
    echo 1. You ran this as Administrator
    echo 2. Windows Firewall is enabled
    echo.
)

echo.
echo Press any key to close...
pause >nul

