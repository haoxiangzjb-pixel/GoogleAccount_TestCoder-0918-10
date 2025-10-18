#!/bin/bash

# 脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息 (在Linux环境下模拟PowerShell的环境变量)
username=$(whoami)
hostname=$(hostname)
homedir=$(eval echo ~$username)
current_dir=$(pwd)

echo "当前用户信息:"
echo "用户名: $username"
echo "主机名: $hostname"
echo "主目录: $homedir"
echo "当前目录: $current_dir"

# 生成随机文件名
random_number=$((RANDOM % 99999))
random_filename="user_info_${random_number}.ps1"

# 创建包含用户信息的PowerShell风格脚本内容
cat > "$random_filename" << EOF
# 随机生成的用户信息脚本
# 此脚本在Linux环境中模拟PowerShell用户信息获取

Write-Host "用户详细信息:"
Write-Host "UserName : $username"
Write-Host "ComputerName : $hostname"
Write-Host "HomeDirectory : $homedir"
Write-Host "CurrentDirectory : $current_dir"

# 模拟PowerShell哈希表结构
userDetails = @{
    UserName = "$username"
    ComputerName = "$hostname"
    HomeDirectory = "$homedir"
    CurrentDirectory = "$current_dir"
}
EOF

echo "用户信息已保存到文件: $random_filename"