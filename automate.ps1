# automate.ps1 - Complete build automation script
param(
    [switch]$SkipTests,
    [switch]$RunApp,
    [switch]$CleanOnly
)

Write-Host "=" * 50 -ForegroundColor Cyan
Write-Host "DevOps Maven Build Automation" -ForegroundColor Cyan
Write-Host "=" * 50 -ForegroundColor Cyan
Write-Host "Started at: $(Get-Date)" -ForegroundColor Yellow
Write-Host ""

if ($CleanOnly) {
    Write-Host "🧹 Cleaning project..." -ForegroundColor Yellow
    mvn clean
    exit
}

# Step 1: Clean
Write-Host "🧹 Step 1: Cleaning previous builds..." -ForegroundColor Yellow
mvn clean
if ($LASTEXITCODE -ne 0) { exit }

# Step 2: Compile
Write-Host "`n📝 Step 2: Compiling source code..." -ForegroundColor Yellow
mvn compile
if ($LASTEXITCODE -ne 0) { exit }

# Step 3: Test
if ($SkipTests) {
    Write-Host "`n⏭️  Step 3: Skipping tests..." -ForegroundColor Yellow
} else {
    Write-Host "`n🧪 Step 3: Running tests..." -ForegroundColor Yellow
    mvn test
    if ($LASTEXITCODE -ne 0) { exit }
}

# Step 4: Package
Write-Host "`n📦 Step 4: Packaging JAR..." -ForegroundColor Yellow
mvn package
if ($LASTEXITCODE -ne 0) { exit }

# Step 5: Show results
Write-Host "`n✅ BUILD SUCCESSFUL!" -ForegroundColor Green
$jar = Get-ChildItem target\*.jar | Where-Object { $_.Name -notlike "*original*" }
Write-Host "📁 Artifact: $($jar.Name)" -ForegroundColor Green
Write-Host "📏 Size: $([math]::Round($jar.Length/1024, 2)) KB" -ForegroundColor Green

# Step 6: Run app if requested
if ($RunApp) {
    Write-Host "`n🚀 Running application..." -ForegroundColor Cyan
    Write-Host "-" * 40 -ForegroundColor Gray
    java -jar $jar.FullName
    Write-Host "-" * 40 -ForegroundColor Gray
}

Write-Host "`nFinished at: $(Get-Date)" -ForegroundColor Yellow