# simple-pipeline.ps1 - Ultra simple working pipeline
Write-Host "========================================"
Write-Host "DevOps Maven Pipeline"
Write-Host "========================================"
Write-Host ""

Write-Host "[1/4] Cleaning and Building..."
mvn clean compile

Write-Host ""
Write-Host "[2/4] Running Tests..."
mvn test

Write-Host ""
Write-Host "[3/4] Creating JAR..."
mvn package

Write-Host ""
Write-Host "[4/4] Running Application..."
mvn exec:java -Dexec.mainClass="com.devops.app.App"

Write-Host ""
Write-Host "========================================"
Write-Host "SUCCESS! Build pipeline complete"
Write-Host "========================================"