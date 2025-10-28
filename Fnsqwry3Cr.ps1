# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get the current user
$current_user = $env:USERNAME
$computer_name = $env:COMPUTERNAME
$user_domain = $env:USERDOMAIN

# Get additional user information using Get-LocalUser (if available)
try {
    $local_user = Get-LocalUser -Name $current_user -ErrorAction SilentlyContinue
}
catch {
    $local_user = $null
}

# Display user information
Write-Host "Username: $current_user"
Write-Host "Computer Name: $computer_name"
Write-Host "User Domain: $user_domain"

if ($local_user) {
    Write-Host "Full Name: $($local_user.FullName)"
    Write-Host "Description: $($local_user.Description)"
    Write-Host "Enabled: $($local_user.Enabled)"
    Write-Host "Password Expires: $($local_user.PasswordExpires)"
}

# Alternative method using WMI
Write-Host "`nAlternative method using WMI:"
$wmi_user = Get-WmiObject -Class Win32_ComputerSystem | Select-Object UserName
Write-Host "WMI Username: $($wmi_user.UserName)"

# Get user's SID
try {
    $user_sid = (New-Object System.Security.Principal.NTAccount($env:USERDOMAIN, $env:USERNAME)).Translate([System.Security.Principal.SecurityIdentifier]).Value
    Write-Host "User SID: $user_sid"
}
catch {
    Write-Host "Could not retrieve user SID"
}