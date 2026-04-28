# Create pipeline.bat using PowerShell
@'
@echo off
echo ========================================
echo DevOps Maven Pipeline
echo ========================================
echo.

echo [1/4] Cleaning and Building...
call mvn clean compile
if errorlevel 1 goto error

echo.
echo [2/4] Running Tests...
call mvn test
if errorlevel 1 goto error

echo.
echo [3/4] Creating JAR...
call mvn package
if errorlevel 1 goto error

echo.
echo [4/4] Running Application...
call mvn exec:java -Dexec.mainClass="com.devops.app.App"

echo.
echo ========================================
echo SUCCESS! Build pipeline complete
echo ========================================
goto end

:error
echo.
echo ========================================
echo BUILD FAILED!
echo ========================================

:end
pause
'@ | Out-File -FilePath pipeline.bat -Encoding ASCII

# Verify it was created
dir pipeline.bat