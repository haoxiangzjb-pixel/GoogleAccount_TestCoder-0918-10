#!/usr/bin/perl
use strict;
use warnings;

# 日志解析结果
# 源日志文件: test.log
# 解析时间: Mon Oct 27 16:01:54 2025

# 总错误数
our $TOTAL_ERRORS = 8;

# 各类型错误统计
our %ERROR_COUNTS = (
    'Connection' => 1,
    'Critical' => 1,
    'Database' => 1,
    'Exception' => 1,
    'Failed' => 1,
    'Fatal' => 1,
    'File' => 1,
    'Invalid' => 1,
);

# 打印统计结果的函数
sub print_statistics {
    print "日志统计结果:\n";
    print "总错误数: $TOTAL_ERRORS\n";
    print "各类型错误统计:\n";
    for my $type (sort keys %ERROR_COUNTS) {
        print "  $type: $ERROR_COUNTS{$type}\n";
    }
}

# 如果直接运行此脚本，则打印统计结果
if (!caller) {
    print_statistics();
}
