#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：Assistant
# 日期：$(date +%Y-%m-%d)

echo "系统内存使用情况报告"
echo "======================"
echo "生成时间: $(date)"
echo ""

# 使用 free 命令获取内存信息
echo "内存摘要："
free -h

echo ""
echo "详细内存信息："
free -b

echo ""
echo "内存使用百分比："
MEMORY_PERCENT=$(free | awk 'NR==2{printf "%.2f", $3*100/$2}')
echo "内存使用率: ${MEMORY_PERCENT}%"

echo ""
echo "内存使用最高的进程："
ps aux --sort=-%mem | head -11

echo ""
echo "完成内存使用情况检查"