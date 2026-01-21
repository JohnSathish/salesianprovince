# Firebase Push Notification Test Script
param(
    [Parameter(Mandatory=$true)]
    [string]$ServerKey,
    
    [Parameter(Mandatory=$false)]
    [string]$Topic = "all_users"
)

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "  Firebase Push Notification Test" -ForegroundColor Yellow
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Validate Server Key
if ($ServerKey.Length -lt 100) {
    Write-Host "ERROR: Server Key seems too short!" -ForegroundColor Red
    Write-Host "Expected length: 150+ characters" -ForegroundColor Yellow
    Write-Host "Your key length: $($ServerKey.Length) characters" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "The key you provided looks like a WEB API KEY or SENDER ID," -ForegroundColor Yellow
    Write-Host "not the SERVER KEY." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Get your Server Key from:" -ForegroundColor Cyan
    Write-Host "  1. Firebase Console -> Project Settings" -ForegroundColor White
    Write-Host "  2. Cloud Messaging tab" -ForegroundColor White
    Write-Host "  3. Scroll to 'Project credentials'" -ForegroundColor White
    Write-Host "  4. Copy 'Server key' (starts with AAAA...)" -ForegroundColor White
    Write-Host ""
    Write-Host "NOT the 'Web API Key' or 'Sender ID'!" -ForegroundColor Red
    exit 1
}

Write-Host "Configuration:" -ForegroundColor Green
Write-Host "  Server Key: $($ServerKey.Substring(0,20))...***" -ForegroundColor Gray
Write-Host "  Topic: $Topic" -ForegroundColor Gray
Write-Host ""

# Prepare headers
$headers = @{
    "Authorization" = "key=$ServerKey"
    "Content-Type" = "application/json"
}

# Prepare notification body
$body = @{
    "to" = "/topics/$Topic"
    "priority" = "high"
    "notification" = @{
        "title" = "Test Birthday"
        "body" = "Happy Birthday from Firebase!"
        "sound" = "default"
    }
    "data" = @{
        "type" = "birthday"
        "id" = "123"
    }
} | ConvertTo-Json -Depth 10

Write-Host "Sending notification to topic: $Topic..." -ForegroundColor Yellow
Write-Host ""

try {
    $response = Invoke-RestMethod -Uri "https://fcm.googleapis.com/fcm/send" -Method Post -Headers $headers -Body $body -ErrorAction Stop
    
    Write-Host "SUCCESS! Notification sent!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Response:" -ForegroundColor Cyan
    Write-Host "  Message ID: $($response.message_id)" -ForegroundColor Gray
    Write-Host "  Success: $($response.success)" -ForegroundColor Gray
    Write-Host "  Failure: $($response.failure)" -ForegroundColor Gray
    Write-Host ""
    
    if ($response.success -gt 0) {
        Write-Host "SUCCESS: Notification delivered!" -ForegroundColor Green
        Write-Host "Check your phone for the notification." -ForegroundColor White
    } else {
        Write-Host "WARNING: No devices received the notification!" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Possible causes:" -ForegroundColor White
        Write-Host "  - No devices subscribed to topic '$Topic'" -ForegroundColor Gray
        Write-Host "  - App not installed or not opened yet" -ForegroundColor Gray
        Write-Host "  - Firebase not initialized in app" -ForegroundColor Gray
        Write-Host ""
        Write-Host "Solutions:" -ForegroundColor Cyan
        Write-Host "  1. Make sure you installed the 76.5 MB APK" -ForegroundColor White
        Write-Host "  2. Open the app and wait 15 seconds" -ForegroundColor White
        Write-Host "  3. Close and reopen the app" -ForegroundColor White
        Write-Host "  4. Try sending again" -ForegroundColor White
    }
    
} catch {
    Write-Host "ERROR: Failed to send notification!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Error details:" -ForegroundColor Yellow
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    
    if ($_.Exception.Message -like "*401*" -or $_.Exception.Message -like "*Unauthorized*") {
        Write-Host "This is an AUTHENTICATION ERROR!" -ForegroundColor Red
        Write-Host "Your Server Key is invalid or incorrect." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Please check:" -ForegroundColor Cyan
        Write-Host "  1. You copied the FULL Server Key (not partial)" -ForegroundColor White
        Write-Host "  2. You copied from 'Server key' field (not Web API Key)" -ForegroundColor White
        Write-Host "  3. No extra spaces at the beginning or end" -ForegroundColor White
    }
    
    exit 1
}

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
