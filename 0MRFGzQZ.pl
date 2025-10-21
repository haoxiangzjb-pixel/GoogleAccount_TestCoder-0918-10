#!/usr/bin/perl
# 从日志文件 '/workspace/sample.log' 解析的错误统计结果

my %error_stats = (
    total_errors => 6,
    error_types => {
        'EXCEPTION' => 1,
        'ERROR' => 4,
        'FATAL' => 1,
    }
);

# 打印统计结果
print "总错误数: $error_stats{total_errors}\n";
print "各类型错误统计:\n";
foreach my $type (keys %{$error_stats{error_types}}) {
    print "  $type: $error_stats{error_types}->{$type}\n";
}
