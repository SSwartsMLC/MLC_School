# build.ps1
# Packages the solution folder into an importable .zip for Copilot Studio
# Usage: .\scripts\build.ps1
# Usage with version: .\scripts\build.ps1 -Version "1.1.0"

param(
    [string]$Version = "1.0.0"
)

$ProjectRoot = Split-Path -Parent $PSScriptRoot
$SolutionFolder = Join-Path $ProjectRoot "solution"
$ReleasesFolder = Join-Path $ProjectRoot "releases"
$OutputZip = Join-Path $ReleasesFolder "SchoolAgentBuilder_v$Version.zip"

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "  School Agent Builder — Package Build" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Validate solution folder exists
if (-not (Test-Path $SolutionFolder)) {
    Write-Error "Solution folder not found: $SolutionFolder"
    exit 1
}

# Update version in solution.xml
$SolutionXml = Join-Path $SolutionFolder "solution.xml"
if (Test-Path $SolutionXml) {
    $xml = Get-Content $SolutionXml -Raw
    $xml = $xml -replace '<Version>.*?</Version>', "<Version>$Version.0</Version>"
    Set-Content $SolutionXml $xml -Encoding UTF8
    Write-Host "✅ Updated version in solution.xml to $Version.0" -ForegroundColor Green
}

# Remove old zip if exists
if (Test-Path $OutputZip) {
    Remove-Item $OutputZip -Force
    Write-Host "🗑️  Removed old release zip" -ForegroundColor Yellow
}

# Create the zip
Compress-Archive -Path "$SolutionFolder\*" -DestinationPath $OutputZip -CompressionLevel Optimal
Write-Host "📦 Created: releases\SchoolAgentBuilder_v$Version.zip" -ForegroundColor Green

Write-Host ""
Write-Host "--------------------------------------"
Write-Host "IMPORT STEPS:" -ForegroundColor White
Write-Host "  1. Go to make.powerapps.com"
Write-Host "  2. Select your environment (top right)"
Write-Host "  3. Solutions → Import solution"
Write-Host "  4. Upload: releases\SchoolAgentBuilder_v$Version.zip"
Write-Host "  5. Follow the import wizard"
Write-Host "  6. Open in Copilot Studio and replace [SCHOOL NAME]"
Write-Host "--------------------------------------"
Write-Host ""
Write-Host "✅ Build complete!" -ForegroundColor Green
