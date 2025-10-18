#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 获取命令行参数 - 日志文件路径
my $log_file = $ARGV[0];
if (!$log_file) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

# 检查日志文件是否存在
if (!-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 统计错误次数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;

open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

while (my $line = <$fh>) {
    # 检查各种错误模式
    if ($line =~ /ERROR|Error|error|FATAL|Fatal|fatal/) {
        $error_count++;
    }
    if ($line =~ /WARNING|Warning|warning/) {
        $warning_count++;
    }
    if ($line =~ /CRITICAL|Critical|critical/) {
        $critical_count++;
    }
}

close($fh);

# 打印统计结果到控制台
print "日志文件: $log_file\n";
print "错误 (ERROR/FATAL) 次数: $error_count\n";
print "警告 (WARNING) 次数: $warning_count\n";
print "严重 (CRITICAL) 次数: $critical_count\n";

# 生成随机文件名用于保存结果
my $random_name = "error_stats_" . int(rand(10000)) . "_" . time() . ".pl";
my $output_file = $random_name;

# 创建包含统计信息的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 统计结果生成于 " . localtime() . "\n";
print $out_fh "# 来源日志文件: $log_file\n";
print $out_fh "\n";
print $out_fh "# 错误统计\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "\n";
print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"错误 (ERROR/FATAL) 次数: \$error_count\\n\";\n";
print $out_fh "print \"警告 (WARNING) 次数: \$warning_count\\n\";\n";
print $out_fh "print \"严重 (CRITICAL) 次数: \$critical_count\\n\";\n";
print $out_fh "\n";
print $out_fh "# 可以通过运行此脚本查看统计结果\n";

close($out_fh);

print "\n统计结果已保存到随机命名的Perl脚本: $output_file\n";
print "要运行此脚本，请执行: perl $output_file\n";