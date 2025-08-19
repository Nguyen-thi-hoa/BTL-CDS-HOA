@echo off
echo 🎓 Starting AI Student Career Advisor Development...
echo.
echo 📋 Project: AI Student Career Advisor
echo 🎯 Purpose: Smart career counseling for students
echo 🤖 Features: OCR, AI Chatbot, Job Matching, Career Analysis
echo.

REM Refresh PATH
set PATH=%PATH%;C:\Program Files\nodejs

REM Check if we're in the right directory
if not exist package.json (
    echo ❌ package.json not found. Make sure you're in the project directory.
    echo.
    echo 📁 Current directory: %CD%
    echo 📄 Looking for: package.json
    pause
    exit /b 1
)

REM Check for required files
if not exist "jobs_synthetic_diverse_200.xlsx" (
    echo ⚠️  Warning: jobs_synthetic_diverse_200.xlsx not found
    echo    This file contains job data for the application
    echo.
)

REM Check environment files
if not exist ".env.local" (
    if not exist ".env" (
        echo ⚠️  Warning: No .env or .env.local file found
        echo    Please create .env.local file with your GROQ_API_KEY
        echo    Get your key from: https://console.groq.com/
        echo.
    ) else (
        echo ✅ Found .env file
        echo.
    )
) else (
    echo ✅ Found .env.local file
    echo.
)

REM Start development server
echo 🚀 Starting development server...
echo 📱 Local URL: http://localhost:3000
echo 🔧 Hot reload: Enabled
echo.
echo Press Ctrl+C to stop the server
echo.

npm run dev

pause
