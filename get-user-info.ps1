# PowerShell script to get current user information
Write-Host "Getting current user information..."
Write-Host "Username: $($env:USERNAME)"
Write-Host "User Domain: $($env:USERDOMAIN)"
Write-Host "User Profile Path: $($env:USERPROFILE)"
Write-Host "Computer Name: $($env:COMPUTERNAME)"

# Alternative method using Get-CimInstance
$userInfo = Get-CimInstance -ClassName Win32_ComputerSystem
Write-Host "Logged on user (via WMI): $($userInfo.UserName)"

# Get additional user details if on a domain
try {
    $identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    Write-Host "User SID: $($identity.User.Value)"
    Write-Host "Authentication Type: $($identity.AuthenticationType)"
    foreach ($group in $identity.Groups) {
        try {
            $groupName = $group.Translate([System.Security.Principal.NTAccount]).Value
            Write-Host "Group: $groupName"
        } catch {
            # Some SIDs cannot be translated to account names
        }
    }
} catch {
    Write-Host "Could not retrieve additional user details: $_"
}