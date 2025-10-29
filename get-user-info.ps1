# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get the current user
$current_user = $env:USERNAME
$computer_name = $env:COMPUTERNAME
$user_domain = $env:USERDOMAIN
$full_user_name = "$env:USERDOMAIN\$env:USERNAME"

# Display user information
Write-Host "Username: $current_user"
Write-Host "Computer Name: $computer_name"
Write-Host "User Domain: $user_domain"
Write-Host "Full User Name: $full_user_name"

# Alternative method using Get-CimInstance
$user_details = Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$current_user' AND Domain='$user_domain'"
if ($user_details) {
    Write-Host "Full Name: $($user_details.FullName)"
    Write-Host "Caption: $($user_details.Caption)"
    Write-Host "Description: $($user_details.Description)"
}

# Also get user information using whoami command
Write-Host "Alternative user info using whoami:"
whoami /all