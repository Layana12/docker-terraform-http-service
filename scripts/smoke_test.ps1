param(
    [string]$BaseUrl = "http://localhost:8080"
)

$health = Invoke-RestMethod "$BaseUrl/health"
if ($health.status -ne "ok") {
    throw "Health check failed"
}

$root = Invoke-RestMethod "$BaseUrl/"
Write-Host "Service:" $root.service
Write-Host "Health: ok"
