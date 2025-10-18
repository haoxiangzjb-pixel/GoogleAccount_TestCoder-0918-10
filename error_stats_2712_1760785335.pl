#!/usr/bin/perl
# 统计结果生成于 Sat Oct 18 11:02:15 2025
# 来源日志文件: /workspace/sample.log

# 错误统计
my $error_count = 4;
my $warning_count = 2;
my $critical_count = 1;
my $log_file = '/workspace/sample.log';

print "日志文件: $log_file\n";
print "错误 (ERROR/FATAL) 次数: $error_count\n";
print "警告 (WARNING) 次数: $warning_count\n";
print "严重 (CRITICAL) 次数: $critical_count\n";

# 可以通过运行此脚本查看统计结果
