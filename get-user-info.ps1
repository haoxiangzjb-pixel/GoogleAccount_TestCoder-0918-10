# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    HomeDirectory = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
}

# Convert user info to PowerShell hashtable string
$userInfoString = "@{`n"
$userInfoString += "    UserName = '$($currentUserInfo.UserName)'`n"
$userInfoString += "    UserDomain = '$($currentUserInfo.UserDomain)'`n"
$userInfoString += "    ComputerName = '$($currentUserInfo.ComputerName)'`n"
$userInfoString += "    UserSID = '$($currentUserInfo.UserSID)'`n"
$userInfoString += "    FullName = '$($currentUserInfo.FullName)'`n"
$userInfoString += "    HomeDirectory = '$($currentUserInfo.HomeDirectory)'`n"
$userInfoString += "    LogonServer = '$($currentUserInfo.LogonServer)'`n"
$userInfoString += "}`n"

# Generate a random filename with .ps1 extension
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"
$filePath = Join-Path $PSScriptRoot $randomFileName

# Write the user information to the randomly named file
$userInfoString | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "Current user information has been saved to: $filePath"
Write-Host "User Information:"
Write-Host "------------------"
Write-Host "Username: $($currentUserInfo.UserName)"
Write-Host "Domain: $($currentUserInfo.UserDomain)"
Write-Host "Computer Name: $($currentUserInfo.ComputerName)"
Write-Host "Full Name: $($currentUserInfo.FullName)"
Write-Host "Home Directory: $($currentUserInfo.HomeDirectory)"