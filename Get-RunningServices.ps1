# PowerShell script to list running services and save to a random file name
# This is the PowerShell equivalent of the requested cmdlet

# Generate a random file name
$RandomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"

# Get running services and export to the random file
Get-Service | Where-Object {$_.Status -eq "Running"} | Out-File -FilePath $RandomFileName

Write-Host "Running services saved to: $RandomFileName"