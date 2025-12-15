@echo off
chcp 65001 >nul
title Material Stock Management
setlocal enabledelayedexpansion

REM Change to script directory
cd /d "%~dp0"

REM Check if JAR exists
if not exist "target\material-stock-management-1.0.0.jar" (
    echo.
    echo ERROR: JAR file not found!
    echo Please rebuild the project first:
    echo.
    echo C:\Users\LENOVO\.maven\maven-3.9.11\bin\mvn.cmd clean package -DskipTests
    echo.
    pause
    exit /b 1
)

REM Start the app
echo.
echo Starting Material Stock Management v3.5.1...
echo.
echo Opening on: http://localhost:3000
echo.
timeout /t 2

java -jar target/material-stock-management-1.0.0.jar

pause
