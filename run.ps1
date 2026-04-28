# run.ps1 - Fixed version
Write-Host "Building project..." -ForegroundColor Yellow
mvn clean package

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nRunning application..." -ForegroundColor Green
    
    # Find the JAR file (prefer the one with dependencies)
    $jar = Get-ChildItem target\*jar-with-dependencies.jar | Select-Object -First 1
    if (-not $jar) {
        $jar = Get-ChildItem target\*.jar | Where-Object { $_.Name -notlike "*original*" } | Select-Object -First 1
    }
    
    if ($jar) {
        Write-Host "Running: $($jar.Name)" -ForegroundColor Gray
        java -jar $jar.FullName
    } else {
        Write-Host "No JAR file found!" -ForegroundColor Red
    }
} else {
    Write-Host "Build failed!" -ForegroundColor Red
}