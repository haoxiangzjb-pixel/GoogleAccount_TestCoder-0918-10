# 获取当前用户信息
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "当前用户信息："
Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.User)"
Write-Host "是否为管理员: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# 获取环境变量中的用户相关信息
Write-Host "用户目录: $env:USERPROFILE"
Write-Host "用户名 (环境变量): $env:USERNAME"
Write-Host "计算机名: $env:COMPUTERNAME"

# 保存信息到对象中
$userInfo = @{
    UserName = $currentUser.Name
    UserSID = $currentUser.User
    IsAdmin = $currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
    UserProfile = $env:USERPROFILE
    EnvironmentUserName = $env:USERNAME
    ComputerName = $env:COMPUTERNAME
    Timestamp = Get-Date
}

# 显示用户信息对象
$userInfo
