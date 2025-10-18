# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    FullName = (Get-WmiObject Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    HomeDirectory = $env:USERPROFILE
}

# 显示当前用户信息
Write-Host "当前用户信息:"
Write-Host "用户名: $($currentUserInfo.UserName)"
Write-Host "用户域: $($currentUserInfo.UserDomain)"
Write-Host "计算机名: $($currentUserInfo.ComputerName)"
Write-Host "完整姓名: $($currentUserInfo.FullName)"
Write-Host "主目录: $($currentUserInfo.HomeDirectory)"
Write-Host "用户SID: $($currentUserInfo.UserSID)"

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"

# 创建包含用户信息的新PowerShell脚本内容
$newScriptContent = @"
# 随机生成的用户信息脚本
`$userDetails = @{
    UserName = "$($currentUserInfo.UserName)"
    UserDomain = "$($currentUserInfo.UserDomain)"
    ComputerName = "$($currentUserInfo.ComputerName)"
    FullName = "$($currentUserInfo.FullName)"
    HomeDirectory = "$($currentUserInfo.HomeDirectory)"
    UserSID = "$($currentUserInfo.UserSID)"
}

Write-Host "用户详细信息:"
foreach (`$key in `$userDetails.Keys) {
    Write-Host "`$key : `$(`$key)"
}
"@

# 保存到随机命名的.ps1文件
$newScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"