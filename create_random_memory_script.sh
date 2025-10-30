#!/bin/bash

# 创建随机命名的内存检查脚本
random_name="memory_check_$(date +%s)_$$.sh"
random_path="/workspace/$random_name"

# 内存检查脚本内容
cat > "$random_path" << 'EOF'
#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI助手
# 日期：$(date)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo ""

# 使用free命令获取内存信息
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
# 获取内存使用百分比
mem_percentage=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "总内存使用率: $mem_percentage"

echo ""
echo "详细内存信息："
head -n 10 /proc/meminfo

echo ""
echo "内存使用最高的进程："
ps aux --sort=-%mem | head -n 10

echo ""
echo "脚本执行完成！"
EOF

# 设置脚本执行权限
chmod +x "$random_path"

echo "内存检查脚本已创建：$random_path"
echo "脚本内容："
cat "$random_path"