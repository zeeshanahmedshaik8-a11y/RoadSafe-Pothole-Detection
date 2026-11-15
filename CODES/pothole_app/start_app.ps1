# Start Flask App in background (NoNewWindow keeps it in the same console usually, but for background we want to detach)
# Using Start-Process without -Wait launches it independently.
Start-Process python -ArgumentList "app.py" -WindowStyle Minimized

Write-Host "Flask App started (Check manual window if needed)..."
Start-Sleep -Seconds 5

# Start Ngrok in background
Start-Process ngrok -ArgumentList "http 7860" -WindowStyle Minimized

Write-Host "Ngrok started... Waiting for tunnel initialization..."
Start-Sleep -Seconds 5

# Get Ngrok URL with Retry
$maxRetries = 5
$retryCount = 0
$publicUrl = $null

while ($retryCount -lt $maxRetries) {
    try {
        $response = Invoke-RestMethod -Uri "http://127.0.0.1:4040/api/tunnels" -ErrorAction Stop
        if ($response.tunnels.Count -gt 0) {
            $publicUrl = $response.tunnels[0].public_url
            break
        }
    } catch {
        Write-Host "Waiting for ngrok API... (Attempt $($retryCount + 1)/$maxRetries)"
    }
    Start-Sleep -Seconds 2
    $retryCount++
}

if ($publicUrl) {
    Write-Host "--------------------------------------------------"
    Write-Host "Application is running!"
    Write-Host "Public URL: $publicUrl"
    Write-Host "Local URL: http://127.0.0.1:7860"
    Write-Host "--------------------------------------------------"
} else {
    Write-Host "Error: Could not retrieve Ngrok URL. Please check if ngrok started correctly."
    Write-Host "You can manually check http://127.0.0.1:4040/status"
}

Pause
