@echo off
cls
echo ========================================================
echo        Weight Tracker App - Build Tool
echo ========================================================
echo.

REM Check if we are in project root
if not exist "android" (
    echo [ERROR] Android folder not found!
    echo Please make sure this script is in: E:\1\tizhong\tizhong
    pause
    exit /b 1
)

echo [1/4] Copying web files to Android project...
if not exist "android\app\src\main\assets\public" (
    mkdir "android\app\src\main\assets\public"
)

REM Copy files
copy /Y "index.html" "android\app\src\main\assets\public\" >nul 2>&1
copy /Y "manifest.json" "android\app\src\main\assets\public\" >nul 2>&1
copy /Y "sw.js" "android\app\src\main\assets\public\" >nul 2>&1

echo [2/4] Building APK (first build may take a few minutes)...
cd android

REM Check if gradlew.bat exists
if not exist "gradlew.bat" (
    echo [ERROR] gradlew.bat not found!
    echo Please make sure Android project is properly configured.
    pause
    exit /b 1
)

REM Run Gradle build
call gradlew.bat assembleDebug

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Build failed!
    echo Please check your network connection or Gradle configuration.
    pause
    exit /b 1
)

echo [3/4] Build successful!
echo.

REM Copy APK to project root
copy /Y "app\build\outputs\apk\debug\app-debug.apk" "..\WeightTracker_v1.0.0.apk" >nul 2>&1

echo [4/4] Done!
echo ========================================================
echo  APK file generated:
echo  E:\1\tizhong\tizhong\WeightTracker_v1.0.0.apk
echo ========================================================
echo.
echo Installation steps:
echo 1. Transfer APK to your Huawei nova8 phone
echo 2. Enable "Install from unknown sources" in settings
echo 3. Turn off Pure Mode if enabled
echo 4. Tap the APK file to install
echo.
pause
