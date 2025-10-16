#!/bin/bash

# 检查系统内存使用情况并保存到随机命名的.sh文件中

# 生成随机文件名
random_filename=$(mktemp --suffix=.sh)

# 创建内存使用情况检查脚本
cat > "$random_filename" << 'EOF'
#!/bin/bash

echo "内存使用情况报告"
echo "生成时间: $(date)"
echo "---------------------------------------"

# 显示总内存、已用内存和可用内存
echo "内存总览:"
free -h

echo ""
echo "详细内存信息:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"

echo ""
echo "内存使用率最高的进程:"
ps aux --sort=-%mem | head -10

echo ""
echo "完成时间: $(date)"
EOF

# 设置新脚本的执行权限
chmod +x "$random_filename"

echo "内存使用情况检查脚本已创建: $random_filename"
echo "要运行此脚本，请执行: bash $random_filename"