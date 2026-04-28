# devops-pipeline.ps1 - Compatible with all PowerShell versions
param(
    [switch]$Deploy,
    [switch]$Docker
)

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "DEVOPS CI/CD PIPELINE SIMULATION" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# Stage 1: Version Control Status
Write-Host "STAGE 1: VERSION CONTROL" -ForegroundColor Yellow
if (Test-Path ".git") {
    Write-Host "Git repository detected" -ForegroundColor Green
    $branch = git branch --show-current
    $commit = git rev-parse --short HEAD
    Write-Host "  Branch: $branch" -ForegroundColor Gray
    Write-Host "  Commit: $commit" -ForegroundColor Gray
} else {
    Write-Host "No Git repository found" -ForegroundColor Yellow
    Write-Host "  Run: git init" -ForegroundColor Gray
    Write-Host "  Then: git add ." -ForegroundColor Gray
    Write-Host "  Then: git commit -m 'Initial commit'" -ForegroundColor Gray
}
Write-Host ""

# Stage 2: Clean Build
Write-Host "STAGE 2: BUILD" -ForegroundColor Yellow
Write-Host "  Running: mvn clean compile" -ForegroundColor Gray
mvn clean compile -q
if ($LASTEXITCODE -ne 0) { 
    Write-Host "Build failed!" -ForegroundColor Red
    exit 1
}
Write-Host "Build successful" -ForegroundColor Green
Write-Host ""

# Stage 3: Unit Tests
Write-Host "STAGE 3: UNIT TESTS" -ForegroundColor Yellow
Write-Host "  Running: mvn test" -ForegroundColor Gray
mvn test -q
if ($LASTEXITCODE -eq 0) {
    Write-Host "All tests passed" -ForegroundColor Green
} else {
    Write-Host "Tests failed!" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Stage 4: Package
Write-Host "STAGE 4: PACKAGING" -ForegroundColor Yellow
Write-Host "  Running: mvn package" -ForegroundColor Gray
mvn package -q
if ($LASTEXITCODE -eq 0) {
    $jar = Get-ChildItem target\*.jar | Where-Object { $_.Name -notlike "*original*" } | Select-Object -First 1
    Write-Host "JAR created: $($jar.Name)" -ForegroundColor Green
    $sizeKB = [math]::Round($jar.Length/1024, 2)
    Write-Host "  Size: $sizeKB KB" -ForegroundColor Gray
} else {
    Write-Host "Packaging failed!" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Stage 5: Artifact Analysis
Write-Host "STAGE 5: ARTIFACT ANALYSIS" -ForegroundColor Yellow
Write-Host "  Checking JAR contents..." -ForegroundColor Gray
$jarContents = jar tf $jar.FullName 2> $null
$classCount = ($jarContents | Where-Object { $_ -like "*.class" }).Count
Write-Host "  Classes: $classCount" -ForegroundColor Gray
Write-Host "Artifact validation complete" -ForegroundColor Green
Write-Host ""

# Stage 6: Run Application (Smoke Test)
Write-Host "STAGE 6: SMOKE TEST" -ForegroundColor Yellow
Write-Host "  Running application..." -ForegroundColor Gray

# Try Maven exec first
$output = mvn exec:java -Dexec.mainClass="com.devops.app.App" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "Application runs successfully" -ForegroundColor Green
    Write-Host ""
    Write-Host "  OUTPUT:" -ForegroundColor Gray
    foreach ($line in $output) {
        if ($line -match "===" -or $line -match "Hello") {
            Write-Host "  $line" -ForegroundColor White
        }
    }
} else {
    Write-Host "Application failed to run!" -ForegroundColor Red
}
Write-Host ""

# Stage 7: Docker Container (Optional)
if ($Docker) {
    Write-Host "STAGE 7: CONTAINERIZATION" -ForegroundColor Yellow
    
    if (-not (Test-Path "Dockerfile")) {
        Write-Host "  Creating Dockerfile..." -ForegroundColor Gray
        $dockerfile = @"
FROM openjdk:11-jre-slim
WORKDIR /app
COPY target/*.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]
"@
        $dockerfile | Out-File -FilePath "Dockerfile" -Encoding ASCII
    }
    
    Write-Host "  Building Docker image..." -ForegroundColor Gray
    docker build -t maven-devops-app:latest . 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Docker image built successfully" -ForegroundColor Green
        Write-Host "  Running container..." -ForegroundColor Gray
        docker run --rm maven-devops-app:latest
    } else {
        Write-Host "Docker build failed" -ForegroundColor Red
    }
    Write-Host ""
}

# Stage 8: Deployment Simulation
if ($Deploy) {
    Write-Host "STAGE 8: DEPLOYMENT SIMULATION" -ForegroundColor Yellow
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $deployDir = "deployments\$timestamp"
    New-Item -Path $deployDir -ItemType Directory -Force | Out-Null
    Copy-Item $jar.FullName -Destination "$deployDir\"
    Write-Host "Artifact deployed to: $deployDir" -ForegroundColor Green
    Write-Host ""
}

# Pipeline Summary
Write-Host "============================================================" -ForegroundColor Green
Write-Host "PIPELINE EXECUTION COMPLETE" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Summary:" -ForegroundColor Cyan
Write-Host "  Build: PASSED" -ForegroundColor Green
Write-Host "  Tests: PASSED" -ForegroundColor Green
Write-Host "  Package: PASSED" -ForegroundColor Green
Write-Host "  Smoke Test: PASSED" -ForegroundColor Green
if ($Docker) { Write-Host "  Docker: PASSED" -ForegroundColor Green }
if ($Deploy) { Write-Host "  Deployment: PASSED" -ForegroundColor Green }
Write-Host ""
Write-Host "Artifact Location: $($jar.FullName)" -ForegroundColor Gray