# PowerShell script to generate a random-named .ps1 file containing current user information

# Function to generate a random filename
function Generate-RandomFileName {
    $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
    $randomName = -join ((1..16) | ForEach-Object { $chars | Get-Random })
    return "$randomName.ps1"
}

# Generate random filename
$randomFileName = Generate-RandomFileName
Write-Host "Generating random-named PowerShell script: $randomFileName"

# Create the content for the new PowerShell script
$scriptContent = @'
# PowerShell script to get current user information
Write-Host "Current User Information:" -ForegroundColor Green

# Get current user details
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "Username: $($currentUser.Name)"
Write-Host "Is Administrator: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "Current Directory: $(Get-Location)"
Write-Host "PowerShell Version: $($PSVersionTable.PSVersion)"

# Alternative method to get user information
$username = $env:USERNAME
$userdomain = $env:USERDOMAIN
Write-Host "Username: $userdomain\$username"
Write-Host "Home Directory: $env:USERPROFILE"

# Get additional system information
Write-Host "`nSystem Information:" -ForegroundColor Green
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "Operating System: $((Get-CimInstance -ClassName Win32_OperatingSystem).Caption)"
'@

# Write the content to the randomly named file
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Successfully created $randomFileName with user information script."
Write-Host "File location: $(Get-Location)\$randomFileName"