#!/bin/bash

# 检查系统内存使用情况并保存到随机命名的.sh文件中

# 获取内存使用情况
echo "=== 系统内存使用情况 ==="
free -h

# 获取更详细的内存信息
echo -e "\n=== 详细内存信息 ==="
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

# 获取内存使用率百分比
mem_usage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo -e "\n=== 内存使用率 ==="
echo "当前内存使用率: $mem_usage"

# 创建随机命名的文件来保存这些信息
random_filename="/workspace/memory_report_$(date +%s)_$$.sh"

# 将内存信息保存到随机命名的文件中
{
    echo "# 内存使用报告 - $(date)"
    echo "# 生成时间: $(date)"
    echo ""
    echo "# 内存使用概况:"
    free -h
    echo ""
    echo "# 详细内存信息:"
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    echo ""
    echo "# 内存使用率: $mem_usage"
} > "$random_filename"

echo -e "\n内存信息已保存到文件: $random_filename"

# 显示生成的文件内容
echo -e "\n=== 生成的文件内容 ==="
cat "$random_filename"