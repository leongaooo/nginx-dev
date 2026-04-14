try {
    $result = (New-Object Net.WebClient).DownloadString('http://localhost:8090/ps/api/user/page?page=1&size=10')
    Write-Host "API Response Length: $($result.Length)"
    Write-Host "First 200 chars: $($result.Substring(0, [Math]::Min(200, $result.Length)))"
} catch {
    Write-Host "API Error: $($_.Exception.Message)"
}
