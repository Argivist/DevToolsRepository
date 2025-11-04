# Install-Tools.ps1
# PowerShell script to install React Native App Build dev tools globally

$ErrorActionPreference = "Stop"

$SCRIPT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Installing React Native App Build Tools..." -ForegroundColor Blue
Write-Host ""

Push-Location $SCRIPT_DIR

try {
    # Make sure npm is available
    if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
        Write-Host "Error: npm not found. Please install Node.js first." -ForegroundColor Red
        exit 1
    }

    # Install globally via npm link
    npm link

    Write-Host ""
    Write-Host "═══════════════════════════════════════════" -ForegroundColor Green
    Write-Host "✓ React Native App Build Tools Installed!" -ForegroundColor Green
    Write-Host "═══════════════════════════════════════════" -ForegroundColor Green
    Write-Host ""
    Write-Host "Available commands:" -ForegroundColor Yellow
    Write-Host "  • create-feature <name>      - Create a feature module"
    Write-Host "  • create-component <name>    - Create a component"
    Write-Host "  • create-screen <name>       - Create a screen"
    Write-Host "  • create-hook <name>         - Create a hook"
    Write-Host "  • create-readme             - Generate README"
    Write-Host ""
    Write-Host "Usage examples:" -ForegroundColor Cyan
    Write-Host "  cd src/features; create-feature Auth"
    Write-Host "  cd src/shared/components; create-component Button"
    Write-Host ""
    Write-Host "To uninstall: cd tools; npm run uninstall-global"
    Write-Host ""
}
catch {
    Write-Host "Error during installation: $_" -ForegroundColor Red
    exit 1
}
finally {
    Pop-Location
}
