#!/bin/bash

# 检查系统内存使用情况的脚本

echo "内存使用情况报告"
echo "生成时间: $(date)"
echo "=================================="

# 显示总的内存信息
echo "总内存信息:"
free -h
echo ""

# 显示详细的内存信息
echo "详细内存信息:"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
echo ""

# 计算并显示内存使用百分比（使用awk替代bc）
mem_info=$(free | grep Mem)
total_mem=$(echo $mem_info | awk '{print $2}')
used_mem=$(echo $mem_info | awk '{print $3}')
mem_percentage=$(echo $used_mem $total_mem | awk '{printf("%.2f", $1 * 100 / $2)}')

echo "内存使用率: $mem_percentage%"

# 创建随机命名的文件来保存结果
random_filename="memory_report_$(date +%s)_$$.sh"
echo "正在将结果保存到: $random_filename"

# 将结果写入随机命名的文件
cat > "$random_filename" << EOF
# 内存使用情况报告
# 生成时间: $(date)
# ==================================
# 总内存信息:
$(free -h | sed 's/^/# /')
# 
# 详细内存信息:
$(cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached" | sed 's/^/# /')
# 
# 内存使用率: $mem_percentage%
EOF

# 设置随机文件为可执行
chmod +x "$random_filename"

echo "脚本已保存到: $random_filename"