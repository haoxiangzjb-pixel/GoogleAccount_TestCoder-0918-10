# PowerShell脚本：获取当前用户信息
# 获取当前用户名
$username = $env:USERNAME
if (-not $username) {
    $username = $env:USER
}

# 获取当前用户域（如果存在）
$domain = $env:USERDOMAIN

# 获取用户主目录
$homeDir = $env:USERPROFILE
if (-not $homeDir) {
    $homeDir = $env:HOME
}

# 获取当前用户的所有信息（适用于Windows）
if (Get-Command Get-LocalUser -ErrorAction SilentlyContinue) {
    try {
        $currentUser = Get-LocalUser -Name $username -ErrorAction SilentlyContinue
    }
    catch {
        $currentUser = $null
    }
}

# 显示用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
Write-Host "用户名: $username"
Write-Host "用户域: $domain"
Write-Host "主目录: $homeDir"

if ($currentUser) {
    Write-Host "全名: $($currentUser.FullName)"
    Write-Host "描述: $($currentUser.Description)"
    Write-Host "启用状态: $($currentUser.Enabled)"
    Write-Host "密码最后设置时间: $($currentUser.PasswordLastSet)"
    Write-Host "上次登录时间: $($currentUser.LastLogon)"
}

# 也可以使用whoami命令获取更多信息
Write-Host "`n使用whoami命令获取的信息：" -ForegroundColor Green
whoami /all