#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：系统管理员
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "----------------------------------------"

# 显示内存使用情况（以MB为单位）
echo "内存使用情况（MB）："
free -m

echo "----------------------------------------"

# 显示内存使用百分比
MEMORY_PERCENT=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "总内存使用率：$MEMORY_PERCENT"

echo "----------------------------------------"

# 显示详细内存信息
echo "详细内存信息："
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree)"

echo "----------------------------------------"

# 如果内存使用率超过80%，发出警告
MEMORY_NUM=$(echo "$MEMORY_PERCENT" | sed 's/%//' | cut -d. -f1)
if [ $MEMORY_NUM -gt 80 ]; then
    echo "警告：内存使用率过高！"
else
    echo "内存使用情况正常。"
fi

echo "----------------------------------------"
echo "报告生成完成。"