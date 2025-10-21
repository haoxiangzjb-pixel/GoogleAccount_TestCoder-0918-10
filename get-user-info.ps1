# PowerShell script to get current user information
# Get the current user details
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, WindowsInstallationType, WindowsBuildLabEx
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Current User Information:" -ForegroundColor Green
Write-Host "Username: $($currentUser.Name)"
Write-Host "User Type: $($currentUser.User)"
Write-Host "Is Administrator: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "Current Directory: $(Get-Location)"
Write-Host "PowerShell Version: $($PSVersionTable.PSVersion)"

# Alternative method to get user information
Write-Host "`nAlternative User Information:" -ForegroundColor Green
$username = $env:USERNAME
$userdomain = $env:USERDOMAIN
Write-Host "Username: $userdomain\$username"
Write-Host "Home Directory: $env:USERPROFILE"

# Get additional system information
Write-Host "`nSystem Information:" -ForegroundColor Green
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Operating System: $((Get-CimInstance -ClassName Win32_OperatingSystem).Caption)"