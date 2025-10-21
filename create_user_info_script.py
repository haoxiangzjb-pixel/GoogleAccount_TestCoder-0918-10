import os
import random
import string

def generate_random_filename():
    """生成一个随机的.ps1文件名"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.ps1"

def create_powershell_script():
    """创建PowerShell脚本来获取当前用户信息"""
    powershell_code = '''# 获取当前用户信息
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
'''
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 将PowerShell代码写入文件
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_code)
    
    print(f"PowerShell脚本已创建: {filename}")
    return filename

if __name__ == "__main__":
    create_powershell_script()