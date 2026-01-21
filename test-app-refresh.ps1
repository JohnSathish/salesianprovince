Write-Host "=== FORCE REFRESH APP ===" -ForegroundColor Cyan
Write-Host ""

# Force stop the app
Write-Host "1. Force stopping app..." -ForegroundColor Yellow
adb shell am force-stop com.salesianprovince.app

Start-Sleep -Seconds 1

# Clear app cache
Write-Host "2. Clearing app cache..." -ForegroundColor Yellow
adb shell pm clear com.salesianprovince.app

Start-Sleep -Seconds 1

# Launch app
Write-Host "3. Launching app..." -ForegroundColor Green
adb shell am start -n com.salesianprovince.app/.MainActivity

Write-Host ""
Write-Host "✅ App refreshed! Please login again and test." -ForegroundColor Green
