# Firebase Push Notification Test Script
# Usage: Replace SERVER_KEY with your actual Firebase Server Key

param(
    [Parameter(Mandatory=$true)]
    [string]$ServerKey,
    
    [Parameter(Mandatory=$false)]
    [string]$Topic = "all_users",
    
    [Parameter(Mandatory=$false)]
    [string]$Title = "Test Notification 🔔",
    
    [Parameter(Mandatory=$false)]
    [string]$Message = "Testing Firebase Cloud Messaging!"
)

Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "  Firebase Push Notification Test" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

# Validate Server Key
if ($ServerKey.Length -lt 100) {
    Write-Host "❌ ERROR: Server Key seems too short!" -ForegroundColor Red
    Write-Host "   Expected length: ~150+ characters" -ForegroundColor Yellow
    Write-Host "   Your key length: $($ServerKey.Length) characters" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Get your Server Key from:" -ForegroundColor Cyan
    Write-Host "  Firebase Console → Project Settings → Cloud Messaging → Server key" -ForegroundColor White
    exit 1
}

Write-Host "📋 Configuration:" -ForegroundColor Green
Write-Host "   Server Key: $($ServerKey.Substring(0,20))...***" -ForegroundColor Gray
Write-Host "   Topic: $Topic" -ForegroundColor Gray
Write-Host "   Title: $Title" -ForegroundColor Gray
Write-Host "   Message: $Message" -ForegroundColor Gray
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
        "title" = $Title
        "body" = $Message
        "sound" = "default"
        "click_action" = "FLUTTER_NOTIFICATION_CLICK"
    }
    "data" = @{
        "type" = "test"
        "timestamp" = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
        "click_action" = "FLUTTER_NOTIFICATION_CLICK"
    }
} | ConvertTo-Json -Depth 10

Write-Host "📤 Sending notification..." -ForegroundColor Yellow

try {
    $response = Invoke-RestMethod -Uri "https://fcm.googleapis.com/fcm/send" -Method Post -Headers $headers -Body $body -ErrorAction Stop
    
    Write-Host "✅ SUCCESS! Notification sent!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 Response:" -ForegroundColor Cyan
    Write-Host "   Message ID: $($response.message_id)" -ForegroundColor Gray
    Write-Host "   Success: $($response.success)" -ForegroundColor Gray
    Write-Host "   Failure: $($response.failure)" -ForegroundColor Gray
    Write-Host ""
    
    if ($response.success -gt 0) {
        Write-Host "🎉 Notification delivered successfully!" -ForegroundColor Green
        Write-Host "   Check your phone for the notification." -ForegroundColor White
    } else {
        Write-Host "⚠️  WARNING: No devices received the notification!" -ForegroundColor Yellow
        Write-Host "   This could mean:" -ForegroundColor White
        Write-Host "   - No devices subscribed to topic '$Topic'" -ForegroundColor Gray
        Write-Host "   - App not installed or not opened yet" -ForegroundColor Gray
        Write-Host "   - Firebase not initialized in app" -ForegroundColor Gray
    }
    
} catch {
    Write-Host "❌ ERROR: Failed to send notification!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Error details:" -ForegroundColor Yellow
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "Common causes:" -ForegroundColor Cyan
    Write-Host "  1. Invalid Server Key" -ForegroundColor Gray
    Write-Host "  2. Network connection issue" -ForegroundColor Gray
    Write-Host "  3. Firebase Cloud Messaging API not enabled" -ForegroundColor Gray
    exit 1
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
