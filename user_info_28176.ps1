# 随机生成的用户信息脚本
# 此脚本在Linux环境中模拟PowerShell用户信息获取

Write-Host "用户详细信息:"
Write-Host "UserName : root"
Write-Host "ComputerName : c-68f31fd7-010ec5a6-c4a3494bfbdf"
Write-Host "HomeDirectory : /root"
Write-Host "CurrentDirectory : /workspace"

# 模拟PowerShell哈希表结构
userDetails = @{
    UserName = "root"
    ComputerName = "c-68f31fd7-010ec5a6-c4a3494bfbdf"
    HomeDirectory = "/root"
    CurrentDirectory = "/workspace"
}
